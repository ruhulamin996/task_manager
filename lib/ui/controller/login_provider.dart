import 'package:flutter/cupertino.dart';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';

class LoginProvider extends ChangeNotifier {

  bool _loginProgress = false;
  String? _errorMessage;

  bool get loginProgress => _loginProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String password) async {
    bool isSuccess = false;

    _loginProgress = true;
    notifyListeners();

    Map<String, dynamic> requestBody = {
      "email": email,
      "password": password,
    };

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.loginUrl,
      body: requestBody,
    );

    if (response.isSuccess && response.responseData['status'] == 'success') {
      UserModel model = UserModel.fromJson(response.responseData['data']);
      String token = response.responseData['token'];
      await AuthController.saveUserData(model, token);

      _errorMessage = 'Successfully Logged In';
      isSuccess = true;

    } else {
      isSuccess = false;
      _errorMessage = response.errorMessage;
    }

    _loginProgress = false;
    notifyListeners();

    return isSuccess;
  }
}