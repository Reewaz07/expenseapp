import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamro_bazar/common/widgetss/custom_profile_widget.dart';
import 'package:hamro_bazar/common/widgetss/custom_settings_tile.dart';
import 'package:hamro_bazar/dashboard/homepagesection/custom_appbar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 59, 72, 91),
      appBar: CustomAppbar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Center(child: CustomProfileWidget()),
              SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    "Account",
                    style: TextStyle(color: Colors.green, fontSize: 22),
                  ),
                ],
              ),
              CustomSettingTle(
                title: "Personal Details",
                subtitle: "Name and Email",
                icon: Icons.person,
                onTap: () {},
              ),
              SizedBox(height: 2),
              CustomSettingTle(
                title: "Password and Security",
                subtitle: "Change your password",
                icon: Icons.password,
                onTap: () {},
              ),
              SizedBox(height: 2),
              CustomSettingTle(
                title: "Notifications",
                // subtitle: "Name and Email",
                icon: Icons.notifications_sharp,
                onTap: () {},
              ),
              SizedBox(height: 2),
              CustomSettingTle(
                title: "Help Centre",
                subtitle: "Cick here for help",
                icon: Icons.help,
                onTap: () {},
              ),
              SizedBox(height: 2),
              CustomSettingTle(
                title: "Contact us",
                subtitle: "Contact us at number or whatsapp",
                icon: Icons.contact_page,
                onTap: () {},
              ),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.go("/loginpage");
                  },
                  icon: Icon(Icons.logout, color: Colors.white),
                  label: Text("Logout", style: TextStyle(color: Colors.white)),
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.red),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
