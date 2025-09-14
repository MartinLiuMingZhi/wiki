import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';

class PopularCategoriesWidget extends StatelessWidget {
  const PopularCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              '热门分类',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {
                // TODO: 更多分类
              },
              child: const Text(
                '更多',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.5,
          children: [
            _buildCategoryCard(
              context,
              icon: Icons.code,
              iconColor: AppTheme.primaryColor,
              backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
              title: '技术文档',
              subtitle: '32 个页面',
              onTap: () {
                context.router.navigateNamed('/wiki');
              },
            ),
            _buildCategoryCard(
              context,
              icon: Icons.design_services,
              iconColor: AppTheme.ebookColor,
              backgroundColor: AppTheme.ebookColor.withOpacity(0.1),
              title: '产品设计',
              subtitle: '18 个页面',
              onTap: () {
                context.router.navigateNamed('/wiki');
              },
            ),
            _buildCategoryCard(
              context,
              icon: Icons.school,
              iconColor: Colors.green,
              backgroundColor: Colors.green.withOpacity(0.1),
              title: '培训资料',
              subtitle: '12 本电子书',
              onTap: () {
                context.router.navigateNamed('/ebook');
              },
            ),
            _buildCategoryCard(
              context,
              icon: Icons.trending_up,
              iconColor: Colors.amber,
              backgroundColor: Colors.amber.withOpacity(0.1),
              title: '行业报告',
              subtitle: '8 本电子书',
              onTap: () {
                context.router.navigateNamed('/ebook');
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String title,
    required String subtitle,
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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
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
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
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
