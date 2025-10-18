import 'package:flutter/material.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/task_card.dart';
import 'package:task_manager/ui/widget/task_statue_counting.dart';

import '../../data/models/task_model.dart';
import '../../data/utils/urls.dart';
import '../widget/snackbar_massage.dart';

class CancelledScreen extends StatefulWidget {
  const CancelledScreen({super.key});

  @override
  State<CancelledScreen> createState() => _CancelledScreenState();
}

class _CancelledScreenState extends State<CancelledScreen> {

  bool _loadingTaskProgress = false;
  List<TaskModel> _cancelledTaskList = [];

  @override
  void initState() {
    super.initState();
    _getCancelledTask();
  }

  Future<void> _getCancelledTask() async {
    _loadingTaskProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.cancelledTaskListUrl,
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _cancelledTaskList = list;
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
                child: Visibility(
                  visible: _loadingTaskProgress == false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: ListView.separated(
                    itemCount: _cancelledTaskList.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        taskModel: _cancelledTaskList[index],
                        refreshParent: (){
                          _getCancelledTask();
                        }
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
