import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';
import 'package:task_manager/ui/widget/task_card.dart';

import '../controller/task_provider.dart';

class CancelledScreen extends StatefulWidget {
  const CancelledScreen({super.key});

  @override
  State<CancelledScreen> createState() => _CancelledScreenState();
}

class _CancelledScreenState extends State<CancelledScreen> {

  late final cancelledScreenProvider = context.read<TaskProvider>();

  @override
  void initState() {
    super.initState();
    cancelledScreenProvider.getCancelledTask();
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
                  builder: (context, cancelledScreenProvider, child) {
                    return Visibility(
                      visible: cancelledScreenProvider.loadingProgress == false,
                      replacement: Center(
                        child: CircularProgressIndicator(),
                      ),
                      child: ListView.separated(
                        itemCount: cancelledScreenProvider.cancelledTaskList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskModel: cancelledScreenProvider.cancelledTaskList[index],
                            refreshParent: (){
                              cancelledScreenProvider.getCancelledTask();
                            }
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
