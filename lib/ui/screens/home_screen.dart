import 'package:flutter/material.dart';
import 'package:task_manager/data/models/status_count_model.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';
import 'package:task_manager/ui/widget/task_card.dart';
import 'package:task_manager/ui/widget/task_statue_counting.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _loadingProgress = false;
  bool _loadingTaskProgress = false;
  List<StatusCountModel> _statusCountList = [];
  List<TaskModel> _newTaskList = [];

  @override
  void initState() {
    super.initState();
    _getStatusCount();
    _getAllNewTask();
  }

  Future<void> _getStatusCount() async {
    _loadingProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );

    if (response.isSuccess) {
      List<StatusCountModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(StatusCountModel.fromJson(item));
      }
      _statusCountList = list;
    } else {
      showSnackBarMassage(context, response.errorMessage!);
    }

    _loadingProgress = false;
    setState(() {});
  }

  Future<void> _getAllNewTask() async {
    _loadingTaskProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.newTaskListUrl
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(TaskModel.fromJson(item));
      }
      _newTaskList = list;
    } else {
      showSnackBarMassage(context, response.errorMessage!);
    }

    _loadingTaskProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              const SizedBox(height: 10),
              SizedBox(
                height: 85,
                child: Visibility(
                  visible: _loadingProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: ListView.separated(
                    itemCount: _statusCountList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return TaskCountByStatusCard(
                        title: _statusCountList[index].status,
                        count: _statusCountList[index].count,
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 4);
                    },
                  ),
                ),
              ),

              Expanded(
                  child: Visibility(
                    visible: _loadingTaskProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount: _newTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel: _newTaskList[index],
                          refreshParent: () {
                            _getAllNewTask();
                            _getStatusCount();
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 10);
                      }),
                  )
              )
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-new').then((value){
            if (value == true){
              _getAllNewTask();
              _getStatusCount();
            }
          });
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
    );
  }
}
