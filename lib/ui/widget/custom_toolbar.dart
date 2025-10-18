import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';

class CustomToolbar extends StatefulWidget implements PreferredSizeWidget {
  const CustomToolbar({super.key, this.fromUpdateProfile});

  final bool? fromUpdateProfile;

  @override
  State<CustomToolbar> createState() => _CustomToolbarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _CustomToolbarState extends State<CustomToolbar> {
  @override


  @override
  Widget build(BuildContext context) {
    final profilePhoto = AuthController.userModel!.photo;
    return AppBar(
      //automaticallyImplyLeading: false,
      title: GestureDetector(
        onTap: () {
          if (widget.fromUpdateProfile ?? false) {
            return;
          }
          Navigator.pushNamed(context, '/update-profile');
        },
        child: Row(
          spacing: 8,
          children: [
            CircleAvatar(
              //backgroundImage: AssetImage('assets/images/ruhulaminkhan.jpg'),
              child: profilePhoto.isNotEmpty ? Image.memory(jsonDecode(profilePhoto)) : Icon(Icons.person),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AuthController.userModel?.fullName ?? ' ',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
                ),
                Text(
                  AuthController.userModel?.email ?? ' ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [IconButton(onPressed: _logOut, icon: Icon(Icons.logout))],
    );
  }

  Future<void> _logOut() async {
    await AuthController.clearUserData();
    Navigator.pushNamedAndRemoveUntil(context, '/login', (predicate) => false);
  }
}
