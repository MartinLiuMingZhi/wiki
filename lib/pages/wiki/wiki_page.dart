import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/common/search_bar_widget.dart';

@RoutePage()
class WikiPage extends StatelessWidget {
  const WikiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('知识库'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: 搜索功能
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              // TODO: 新建文档
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book_outlined,
              size: 64,
              color: AppTheme.neutral400,
            ),
            SizedBox(height: 16),
            Text(
              '知识库功能开发中...',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.neutral500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
