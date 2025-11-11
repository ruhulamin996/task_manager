import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/ui/controller/task_provider.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/task_card.dart';
import 'package:task_manager/ui/widget/task_statue_counting.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  late final homeScreenProvider = context.read<TaskProvider>();

  @override
  void initState() {
    super.initState();
    homeScreenProvider.getStatusCount();
    homeScreenProvider.getAllNewTask();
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
                child: Consumer<TaskProvider>(
                  builder: (context, homeScreenProvider, child) {
                    return Visibility(
                      visible: homeScreenProvider.loadingProgress == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ListView.separated(
                        itemCount: homeScreenProvider.statusCountList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return TaskCountByStatusCard(
                            title: homeScreenProvider.statusCountList[index].status,
                            count: homeScreenProvider.statusCountList[index].count,
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 4);
                        },
                      ),
                    );
                  }
                ),
              ),

              Expanded(
                  child: Consumer<TaskProvider>(
                    builder: (context, homeScreenProvider, child) {
                      return Visibility(
                        visible: homeScreenProvider.loadingProgress == false,
                        replacement: Center(child: CircularProgressIndicator()),
                        child: ListView.separated(
                          itemCount: homeScreenProvider.taskList.length,
                          itemBuilder: (context, index) {
                            return TaskCard(
                              taskModel: homeScreenProvider.taskList[index],
                              refreshParent: () {
                                homeScreenProvider.getStatusCount();
                                homeScreenProvider.getAllNewTask();
                              },
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(height: 10);
                          }),
                      );
                    }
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
              homeScreenProvider.getStatusCount();
              homeScreenProvider.getAllNewTask();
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
