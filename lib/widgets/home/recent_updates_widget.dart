import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';

class RecentUpdatesWidget extends StatelessWidget {
  const RecentUpdatesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              '最近更新',
              style: TextStyle(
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
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            _buildUpdateItem(
              context,
              title: 'API接口设计规范',
              author: '王接口',
              time: '2小时前更新',
              isDocument: true,
            ),
            const SizedBox(height: 12),
            _buildUpdateItem(
              context,
              title: '数据库备份策略',
              author: '张工程师',
              time: '昨天更新',
              isDocument: true,
            ),
            const SizedBox(height: 12),
            _buildUpdateItem(
              context,
              title: '产品设计白皮书.pdf',
              author: '李产品',
              time: '3天前上传',
              isDocument: false,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUpdateItem(
    BuildContext context, {
    required String title,
    required String author,
    required String time,
    required bool isDocument,
  }) {
    return GestureDetector(
      onTap: () {
        if (isDocument) {
          // TODO: 打开文档详情
        } else {
          // TODO: 打开电子书详情
        }
      },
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
            if (!isDocument) ...[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.picture_as_pdf_outlined,
                  color: Colors.red,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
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
}
