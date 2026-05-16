import 'package:flutter/material.dart';
import 'custom/custom_app_bar.dart';
import 'custom/custom_bottom_nav_bar.dart';
import 'custom/custom_text_form_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  List<String> usernames = [];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: const CustomAppBar(),

      body: Padding(
        padding: const EdgeInsets.all(40),

        child: Column(
          children: [

            CustomTextFormField(
            controller: usernameController,
            labelText: "Username",
            icon: Icons.person,
            ),

            const SizedBox(height: 20),

            CustomTextFormField(
  controller: passwordController,
  labelText: "Password",
  icon: Icons.lock,
  obscureText: true,
),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  usernames.add(usernameController.text);
                });

                usernameController.clear();
                passwordController.clear();
              },

              child: const Text("Submit"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: usernames.length,

                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(usernames[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}