import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 45,
      actions: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.search, color: Colors.black),
        ),
        SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.notifications, color: Colors.black),
        ),
      ],
      backgroundColor: Colors.grey.shade200,
      leading: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.menu, color: Colors.black),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(59);
}
