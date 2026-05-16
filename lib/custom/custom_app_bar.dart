import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,

      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),

        onPressed: () {
          Navigator.pop(context);
        },
      ),

      actions: [
        TextButton(
          onPressed: () {
            debugPrint("Login clicked");
          },

          child: const Text(
            "Login",
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ),

        PopupMenuButton(
          icon: const Icon(Icons.notifications),

          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 1,
              child: Text("No Notifications"),
            ),
          ],
        ),

        PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 1,
              child: Text("More"),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}