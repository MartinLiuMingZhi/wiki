import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/ebook/ebook_list_widget.dart';
import '../../widgets/ebook/category_filter_widget.dart';

@RoutePage()
class EbookPage extends StatelessWidget {
  const EbookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('电子书'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: 搜索功能
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              context.router.pushNamed('/ebook/upload');
            },
            icon: const Icon(Icons.upload),
          ),
        ],
      ),
      body: Column(
        children: [
          // 分类筛选
          const CategoryFilterWidget(),
          
          // 电子书列表
          const Expanded(
            child: EbookListWidget(),
          ),
        ],
      ),
    );
  }
}
