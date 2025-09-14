import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';

class EbookListWidget extends StatelessWidget {
  const EbookListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 最近上传
          _buildSection(
            context,
            title: '最近上传',
            children: [
              _buildEbookGridItem(
                context,
                title: '产品设计白皮书.pdf',
                author: '李产品',
                time: '3天前',
                onTap: () {
                  context.router.pushNamed('/ebook/reader/1');
                },
              ),
              _buildEbookGridItem(
                context,
                title: '前端开发规范.pdf',
                author: '张前端',
                time: '1周前',
                onTap: () {
                  context.router.pushNamed('/ebook/reader/2');
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // 热门电子书
          _buildSection(
            context,
            title: '热门电子书',
            children: [
              _buildEbookListItem(
                context,
                title: '项目管理实战指南.pdf',
                author: '王项目',
                time: '2周前上传',
                views: 245,
                downloads: 86,
                isHot: true,
                onTap: () {
                  context.router.pushNamed('/ebook/reader/3');
                },
              ),
              const SizedBox(height: 12),
              _buildEbookListItem(
                context,
                title: '用户体验设计原则.pdf',
                author: '刘设计',
                time: '1个月前上传',
                views: 189,
                downloads: 72,
                isHot: true,
                onTap: () {
                  context.router.pushNamed('/ebook/reader/4');
                },
              ),
              const SizedBox(height: 12),
              _buildEbookListItem(
                context,
                title: '2024年技术趋势报告.pdf',
                author: '市场部',
                time: '2个月前上传',
                views: 312,
                downloads: 124,
                isHot: false,
                onTap: () {
                  context.router.pushNamed('/ebook/reader/5');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {
                // TODO: 查看全部
              },
              child: const Text(
                '查看全部',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.ebookColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildEbookGridItem(
    BuildContext context, {
    required String title,
    required String author,
    required String time,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.neutral200,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 128,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.picture_as_pdf_outlined,
                  size: 48,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$author · $time',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.neutral500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEbookListItem(
    BuildContext context, {
    required String title,
    required String author,
    required String time,
    required int views,
    required int downloads,
    required bool isHot,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.neutral200,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.picture_as_pdf_outlined,
                color: Colors.green,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isHot)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            '热门',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$author · $time',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.neutral500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildStatItem(Icons.visibility, views.toString()),
                      const SizedBox(width: 16),
                      _buildStatItem(Icons.download, downloads.toString()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 12,
          color: AppTheme.neutral500,
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.neutral500,
          ),
        ),
      ],
    );
  }
}
