import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_provider.dart';
import '../../widgets/common/search_bar_widget.dart';
import '../../widgets/home/welcome_card_widget.dart';
import '../../widgets/home/quick_actions_widget.dart';
import '../../widgets/home/recent_updates_widget.dart';
import '../../widgets/home/popular_categories_widget.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部导航栏
            _buildHeader(context),
            
            // 搜索框
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SearchBarWidget(),
            ),
            
            // 主内容区
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    
                    // 欢迎卡片
                    const WelcomeCardWidget(),
                    
                    const SizedBox(height: 24),
                    
                    // 快捷入口
                    const QuickActionsWidget(),
                    
                    const SizedBox(height: 24),
                    
                    // 最近更新
                    const RecentUpdatesWidget(),
                    
                    const SizedBox(height: 24),
                    
                    // 热门分类
                    const PopularCategoriesWidget(),
                    
                    const SizedBox(height: 100), // 为底部导航留出空间
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppTheme.neutral200,
                blurRadius: 1,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            children: [
              // 菜单按钮
              IconButton(
                onPressed: () {
                  // TODO: 打开侧边栏
                },
                icon: const Icon(
                  Icons.menu,
                  color: AppTheme.textPrimary,
                  size: 24,
                ),
              ),
              
              // 标题
              const Expanded(
                child: Text(
                  'Wiki知识库',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // 通知和用户头像
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // TODO: 打开通知
                    },
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: AppTheme.textPrimary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      // TODO: 打开用户菜单
                    },
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppTheme.primaryColor,
                      child: appProvider.currentUser?.avatarUrl != null
                          ? ClipOval(
                              child: Image.network(
                                appProvider.currentUser!.avatarUrl!,
                                width: 36,
                                height: 36,
                                fit: BoxFit.cover,
                              ),
                            )
                          : const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 20,
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
