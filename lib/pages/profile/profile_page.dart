import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_provider.dart';

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('我的'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: 设置
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 64,
                  color: AppTheme.neutral400,
                ),
                SizedBox(height: 16),
                Text(
                  '个人中心功能开发中...',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.neutral500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
