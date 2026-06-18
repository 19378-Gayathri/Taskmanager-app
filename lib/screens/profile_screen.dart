import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../providers/theme_provider.dart';
import '../providers/settings_provider.dart';

import '../services/auth_service.dart';

import 'login_screen.dart';

class ProfileScreen
    extends StatelessWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Profile"),
      ),

      body: ListView(
        padding:
            const EdgeInsets.all(20),

        children: [
         Container(
  padding:
      const EdgeInsets.all(24),

  decoration: BoxDecoration(
    borderRadius:
        BorderRadius.circular(24),

    gradient:
        const LinearGradient(
      colors: [
        Color(0xff4A90E2),
        Color(0xff6FCF97),
      ],
    ),
  ),

  child: Column(
    children: [
      const CircleAvatar(
        radius: 40,

        child: Icon(
          Icons.person,
          size: 40,
        ),
      ),

      const SizedBox(height: 15),

      Text(
        user?.email ?? "",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight:
              FontWeight.bold,
        ),
      ),
    ],
  ),
),

          const SizedBox(
            height: 30,
          ),

          Consumer<ThemeProvider>(
            builder: (
              context,
              provider,
              child,
            ) {
              return SwitchListTile(
                title:
                    const Text(
                        "Dark Mode"),

                value:
                    provider.isDark,

                onChanged:
                    provider
                        .toggleTheme,
              );
            },
          ),

          Consumer<
              SettingsProvider>(
            builder: (
              context,
              provider,
              child,
            ) {
              return SwitchListTile(
                title:
                    const Text(
                        "Notifications"),

                value: provider
                    .notifications,

                onChanged:
                    provider
                        .setNotifications,
              );
            },
          ),

          const SizedBox(
            height: 20,
          ),

          ElevatedButton.icon(
            icon:
                const Icon(Icons.logout),

            label:
                const Text("Logout"),

            onPressed: () async {
              await AuthService()
                  .logout();

              if (!context.mounted)
                return;

              Navigator
                  .pushAndRemoveUntil(
                context,

                MaterialPageRoute(
                  builder:
                      (_) =>
                          const LoginScreen(),
                ),

                (route) => false,
              );
            },
          )
        ],
      ),
    );
  }
}