import 'package:flutter/material.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:intl/intl.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.taskModel,
    required this.refreshParent,
  });

  final TaskModel taskModel;
  final Function refreshParent;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _updateLoadingProgress = false;
  bool _deleteLoadingProgress = false;

  @override
  Widget build(BuildContext context) {

    // 🗓️ তারিখ ও সময় সুন্দরভাবে ফরম্যাট করি এখানে
    DateTime dateTime = DateTime.parse(widget.taskModel.createdDate);
    String formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
    String formattedTime = DateFormat('hh:mm a').format(dateTime);


    return Card(
      child: ListTile(
        title: Text(widget.taskModel.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5,
          children: [
            Text(widget.taskModel.description),

            // 📅 সুন্দরভাবে তারিখ ও সময় দেখানো
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text("Date: $formattedDate"),
                SizedBox(width: 16),
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text("Time: $formattedTime"),
              ],
            ),

            Row(
              children: [
                Chip(
                  label: Text(widget.taskModel.status),
                  backgroundColor: Colors.blue,
                  labelStyle: const TextStyle(color: Colors.white),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    _showStatusDialog();
                  },
                  icon: const Icon(Icons.edit, color: Colors.green),
                ),
                Visibility(
                  visible: _updateLoadingProgress == false,
                  replacement: const Center(child: CircularProgressIndicator()),
                  child: IconButton(
                    onPressed: () {
                      _deleteTask();
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _statusTile('New'),
              _statusTile('Completed'),
              _statusTile('Cancelled'),
              _statusTile('Progress'),
            ],
          ),
        );
      },
    );
  }

  ListTile _statusTile(String status) {
    return ListTile(
      title: Text(status),
      onTap: () {
        Navigator.pop(context);
        _updateTaskStatus(status);
      },
      trailing: widget.taskModel.status == status ? const Icon(Icons.done) : null,
    );
  }

  Future<void> _updateTaskStatus(String status) async {
    _updateLoadingProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.updateTaskStatusUrl(widget.taskModel.id, status),
    );

    if (response.isSuccess) {
      showSnackBarMassage(context, 'Task status updated successfully');
      widget.refreshParent();
    } else {
      showSnackBarMassage(context, response.errorMessage!);
    }

    _updateLoadingProgress = false;
    setState(() {});
  }

  Future<void> _deleteTask() async {
    _deleteLoadingProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.deleteTaskUrl(widget.taskModel.id),
    );

    if (response.isSuccess) {
      showSnackBarMassage(context, 'Task deleted successfully');
      widget.refreshParent();
    } else {
      showSnackBarMassage(context, response.errorMessage!);
    }

    _deleteLoadingProgress = false;
    setState(() {});
  }

}