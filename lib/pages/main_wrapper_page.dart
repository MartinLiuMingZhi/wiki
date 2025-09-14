import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_provider.dart';

@RoutePage()
class MainWrapperPage extends StatelessWidget {
  const MainWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return Scaffold(
          body: const AutoRouter(),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: appProvider.currentBottomNavIndex,
            onTap: (index) {
              appProvider.setBottomNavIndex(index);
              _navigateToPage(context, index);
            },
            selectedItemColor: AppTheme.primaryColor,
            unselectedItemColor: AppTheme.neutral500,
            backgroundColor: Colors.white,
            elevation: 8,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: '首页',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.book_outlined),
                activeIcon: Icon(Icons.book),
                label: '知识库',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.picture_as_pdf_outlined),
                activeIcon: Icon(Icons.picture_as_pdf),
                label: '电子书',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: '我的',
              ),
            ],
          ),
        );
      },
    );
  }

  void _navigateToPage(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.router.navigateNamed('/home');
        break;
      case 1:
        context.router.navigateNamed('/wiki');
        break;
      case 2:
        context.router.navigateNamed('/ebook');
        break;
      case 3:
        context.router.navigateNamed('/profile');
        break;
    }
  }
}
