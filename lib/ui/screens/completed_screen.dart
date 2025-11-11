import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/ui/controller/task_provider.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/task_card.dart';

class CompletedScreen extends StatefulWidget {
  const CompletedScreen({super.key});

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {

  late final completedScreenProvider = context.read<TaskProvider>();

  @override
  void initState() {
    super.initState();
    completedScreenProvider.getCompletedTask();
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
                  builder: (context, completedScreenProvider, child) {
                    return Visibility(
                      visible: completedScreenProvider.loadingProgress == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ListView.separated(
                        itemCount: completedScreenProvider.completedTaskList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskModel: completedScreenProvider.completedTaskList[index],
                            refreshParent: () {
                              completedScreenProvider.getCompletedTask();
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
