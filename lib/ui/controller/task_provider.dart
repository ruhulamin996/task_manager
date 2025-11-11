import 'package:flutter/cupertino.dart';
import 'package:task_manager/data/models/status_count_model.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';

class TaskProvider extends ChangeNotifier {
  bool _loadingProgress = false;
  bool get loadingProgress => _loadingProgress;

  List<StatusCountModel> _statusCountList = [];
  List<StatusCountModel> get statusCountList => _statusCountList;

  List<TaskModel> _taskList = [];
  List<TaskModel> get taskList => _taskList;

  List<TaskModel> _completedTaskList = [];
  List<TaskModel> get completedTaskList => _completedTaskList;

  List<TaskModel> _cancelledTaskList = [];
  List<TaskModel> get cancelledTaskList => _cancelledTaskList;

  List<TaskModel> _progressTaskList = [];
  List<TaskModel> get progressTaskList => _progressTaskList;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> getStatusCount() async {
    bool isSuccess = false;
    _loadingProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );

    if (response.isSuccess) {
      List<StatusCountModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(StatusCountModel.fromJson(item));
      }
      _statusCountList = list;
      isSuccess = true;
      _errorMessage = 'Successfully Loaded';
    } else {
      isSuccess = false;
      _errorMessage = response.errorMessage;
    }

    _loadingProgress = false;
    return isSuccess;
  }

  Future<bool> getAllNewTask() async {
    bool isSuccess = false;
    _loadingProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.newTaskListUrl
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];

      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(TaskModel.fromJson(item));
      }
      _taskList = list;
      isSuccess = true;
      _errorMessage = 'Successfully Loaded';
    } else {
      isSuccess = false;
      _errorMessage = response.errorMessage;
    }

    _loadingProgress = false;
    notifyListeners();
    return isSuccess;
  }

  Future<bool> getCompletedTask() async {
    bool isSuccess = false;
    _loadingProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.completedTaskListUrl,
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']){
        list.add(TaskModel.fromJson(item));
      }
      _completedTaskList = list;
      isSuccess = true;
      _errorMessage = 'Successfully Loaded';
    } else {
      _errorMessage = response.errorMessage;
    }

    _loadingProgress = false;
    notifyListeners();
    return isSuccess;
  }

  Future<bool> getCancelledTask() async {
    bool isSuccess = false;
    _loadingProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.cancelledTaskListUrl,
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(TaskModel.fromJson(item));
      }
      _cancelledTaskList = list;
      isSuccess = true;
      _errorMessage = 'Successfully Loaded';
    } else {
      _errorMessage = response.errorMessage;
    }

    _loadingProgress = false;
    notifyListeners();
    return isSuccess;
  }

  Future<bool> getProgressTask() async {
    bool isSuccess = false;
    _loadingProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.progressTaskListUrl,
    );

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> item in response.responseData['data']) {
        list.add(TaskModel.fromJson(item));
      }
      _progressTaskList = list;
      isSuccess = true;
      _errorMessage = 'Successfully Loaded';
    } else {
      _errorMessage = response.errorMessage;
    }

    _loadingProgress = false;
    notifyListeners();
    return isSuccess;
  }
}