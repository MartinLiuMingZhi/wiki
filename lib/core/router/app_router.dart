import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../pages/main_wrapper_page.dart';
import '../../pages/home/home_page.dart';
import '../../pages/wiki/wiki_page.dart';
import '../../pages/ebook/ebook_page.dart';
import '../../pages/ebook/ebook_upload_page.dart';
import '../../pages/ebook/ebook_info_page.dart';
import '../../pages/ebook/pdf_reader_page.dart';
import '../../pages/profile/profile_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
    // 主页面路由
    AutoRoute(
      page: MainWrapperRoute.page,
      path: '/',
      initial: true,
      children: [
        AutoRoute(
          page: HomeRoute.page,
          path: '/home',
        ),
        AutoRoute(
          page: WikiRoute.page,
          path: '/wiki',
        ),
        AutoRoute(
          page: EbookRoute.page,
          path: '/ebook',
        ),
        AutoRoute(
          page: ProfileRoute.page,
          path: '/profile',
        ),
      ],
    ),
    
    // 电子书相关路由
    AutoRoute(
      page: EbookUploadRoute.page,
      path: '/ebook/upload',
    ),
    AutoRoute(
      page: EbookInfoRoute.page,
      path: '/ebook/info',
    ),
    AutoRoute(
      page: PdfReaderRoute.page,
      path: '/ebook/reader/:ebookId',
    ),
  ];
}

@RoutePage()
class MainWrapperPage extends StatelessWidget {
  const MainWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }
}
