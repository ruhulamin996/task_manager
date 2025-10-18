import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/widget/custom_toolbar.dart';
import 'package:task_manager/ui/widget/photo_picker_field.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';

import '../../data/utils/urls.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _fNameController = TextEditingController();
  final TextEditingController _lNameController = TextEditingController();
  final TextEditingController _mNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedImage;

  @override
  void initState() {
    super.initState();

    UserModel user = AuthController.userModel!;

    _emailController.text = user.email;
    _fNameController.text = user.firstName;
    _lNameController.text = user.lastName;
    _mNumberController.text = user.mobile;
    //_passwordController.text = user.password;
  }

  bool _updateProfileLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomToolbar(fromUpdateProfile: true),

      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              padding: EdgeInsets.all(10),
              width: 500,
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    SizedBox(height: 30),
                    Text(
                      'Update Profile',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    PhotoPickerField(
                      onTap: _pickImage,
                      selectedPhoto: _selectedImage,
                    ),

                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(hintText: 'Email'),
                      enabled: false,
                    ),
                    TextFormField(
                      controller: _fNameController,
                      decoration: InputDecoration(hintText: 'First Name'),
                      validator: (String? value) {
                        if (value?.trim().isEmpty ?? true) {
                          return 'Enter your first name';
                        } else {
                          return null;
                        }
                      },
                    ),
                    TextFormField(
                      controller: _lNameController,
                      decoration: InputDecoration(hintText: 'Last Name'),
                      validator: (String? value) {
                        if (value?.trim().isEmpty ?? true) {
                          return 'Enter your last name';
                        } else {
                          return null;
                        }
                      },
                    ),
                    TextFormField(
                      controller: _mNumberController,
                      decoration: InputDecoration(hintText: 'Mobile'),
                      validator: (String? value) {
                        if (value?.trim().isEmpty ?? true) {
                          return 'Enter your mobile number';
                        } else {
                          return null;
                        }
                      },
                    ),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'Password (Optional)',
                      ),
                      validator: (String? value) {
                        if ((value != null && value.isNotEmpty) &&
                            value.length < 6) {
                          return 'Enter your password more than 6 letters or leave it empty';
                        } else {
                          return null;
                        }
                      },
                    ),
                    Visibility(
                      visible: _updateProfileLoading == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: FilledButton(
                        onPressed: _updateProfile,
                        child: Icon(Icons.arrow_circle_right_outlined),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _updateProfile() {
    if (_formKey.currentState!.validate()) {
      _updateProfileData();
    }
  }

  Future<void> _updateProfileData() async {
    _updateProfileLoading = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "email": _emailController.text.trim(),
      "firstName": _fNameController.text.trim(),
      "lastName": _lNameController.text.trim(),
      "mobile": _mNumberController.text.trim(),
    };

    if (_passwordController.text.isNotEmpty) {
      requestBody['password'] = _passwordController.text;
    }

    String? photoData;
    if (_selectedImage != null) {
      List<int> imageBytes = await _selectedImage!.readAsBytes();
      photoData = jsonEncode(imageBytes);
      requestBody['photo'] = photoData;
    }

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.profileUpdateUrl,
      body: requestBody,
    );

    if (response.isSuccess) {
      _passwordController.clear();

      UserModel model = UserModel(
          id: AuthController.userModel!.id,
          email: _emailController.text.trim(),
          firstName: _fNameController.text.trim(),
          lastName: _lNameController.text.trim(),
          mobile: _mNumberController.text.trim(),
          photo: photoData ?? AuthController.userModel!.photo,
      );
      await AuthController.updateUserData(model);

      Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
      showSnackBarMassage(context, 'Profile updated successfully');
    } else {
      showSnackBarMassage(context, response.errorMessage!);
    }

    _updateProfileLoading = false;
    setState(() {});
  }

  Future<void> _pickImage() async {
    XFile? pikedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pikedImage != null) {
      _selectedImage = pikedImage;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _fNameController.dispose();
    _lNameController.dispose();
    _mNumberController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
