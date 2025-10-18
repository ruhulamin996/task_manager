import 'package:flutter/material.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';
import 'package:task_manager/ui/widget/task_card.dart';
import 'package:task_manager/ui/widget/task_statue_counting.dart';

import '../../data/models/task_model.dart';

class CompletedScreen extends StatefulWidget {
  const CompletedScreen({super.key});

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {

  bool _loadingTaskProgress = false;
  List<TaskModel> _completedTaskList = [];

  @override
  void initState() {
    super.initState();
    _getCompletedTask();
  }

  Future<void> _getCompletedTask() async {
    _loadingTaskProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.completedTaskListUrl,
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList = list;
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
              Expanded(
                child: ListView.separated(
                  itemCount: _completedTaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(
                      taskModel: _completedTaskList[index],
                      refreshParent: (){
                        _getCompletedTask();
                      },
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
