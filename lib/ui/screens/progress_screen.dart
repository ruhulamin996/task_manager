import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/controller/task_provider.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';
import 'package:task_manager/ui/widget/task_card.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  late final progressScreenProvider = context.read<TaskProvider>();

  @override
  void initState() {
    super.initState();
    progressScreenProvider.getProgressTask();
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
                child: Consumer<TaskProvider>(
                  builder: (context, progressScreenProvider, child) {
                    return Visibility(
                      visible: progressScreenProvider.loadingProgress == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ListView.separated(
                        itemCount: progressScreenProvider.progressTaskList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskModel: progressScreenProvider.progressTaskList[index],
                            refreshParent: () {
                              progressScreenProvider.getProgressTask();
                            },
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(height: 3),
                      ),
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
