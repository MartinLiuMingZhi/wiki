// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i1;
import 'package:flutter/material.dart' as _i2;

import '../../pages/ebook/ebook_info_page.dart' as _i8;
import '../../pages/ebook/ebook_page.dart' as _i6;
import '../../pages/ebook/ebook_upload_page.dart' as _i7;
import '../../pages/ebook/pdf_reader_page.dart' as _i9;
import '../../pages/home/home_page.dart' as _i4;
import '../../pages/main_wrapper_page.dart' as _i3;
import '../../pages/profile/profile_page.dart' as _i10;
import '../../pages/wiki/wiki_page.dart' as _i5;

class AppRouter extends _i1.RootStackRouter {
  AppRouter([_i2.GlobalKey<_i2.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i1.PageFactory> pagesMap = {
    MainWrapperRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.MainWrapperPage(),
      );
    },
    HomeRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i4.HomePage(),
      );
    },
    WikiRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.WikiPage(),
      );
    },
    EbookRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i6.EbookPage(),
      );
    },
    ProfileRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i10.ProfilePage(),
      );
    },
    EbookUploadRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i7.EbookUploadPage(),
      );
    },
    EbookInfoRoute.name: (routeData) {
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i8.EbookInfoPage(),
      );
    },
    PdfReaderRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<PdfReaderRouteArgs>(
          orElse: () => PdfReaderRouteArgs(ebookId: pathParams.getString('ebookId')));
      return _i1.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i9.PdfReaderPage(
          key: args.key,
          ebookId: args.ebookId,
        ),
      );
    },
  };

  @override
  List<_i1.RouteConfig> get routes => [
        _i1.RouteConfig(
          MainWrapperRoute.name,
          path: '/',
          children: [
            _i1.RouteConfig(
              HomeRoute.name,
              path: '/home',
              parent: MainWrapperRoute.name,
            ),
            _i1.RouteConfig(
              WikiRoute.name,
              path: '/wiki',
              parent: MainWrapperRoute.name,
            ),
            _i1.RouteConfig(
              EbookRoute.name,
              path: '/ebook',
              parent: MainWrapperRoute.name,
            ),
            _i1.RouteConfig(
              ProfileRoute.name,
              path: '/profile',
              parent: MainWrapperRoute.name,
            ),
          ],
        ),
        _i1.RouteConfig(
          EbookUploadRoute.name,
          path: '/ebook/upload',
        ),
        _i1.RouteConfig(
          EbookInfoRoute.name,
          path: '/ebook/info',
        ),
        _i1.RouteConfig(
          PdfReaderRoute.name,
          path: '/ebook/reader/:ebookId',
        ),
      ];
}

/// generated route for
/// [_i3.MainWrapperPage]
class MainWrapperRoute extends _i1.PageRouteInfo<void> {
  const MainWrapperRoute({List<_i1.PageRouteInfo>? children})
      : super(
          MainWrapperRoute.name,
          path: '/',
          initial: true,
          children: children,
        );

  static const String name = 'MainWrapperRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i4.HomePage]
class HomeRoute extends _i1.PageRouteInfo<void> {
  const HomeRoute()
      : super(
          HomeRoute.name,
          path: '/home',
        );

  static const String name = 'HomeRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i5.WikiPage]
class WikiRoute extends _i1.PageRouteInfo<void> {
  const WikiRoute()
      : super(
          WikiRoute.name,
          path: '/wiki',
        );

  static const String name = 'WikiRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i6.EbookPage]
class EbookRoute extends _i1.PageRouteInfo<void> {
  const EbookRoute()
      : super(
          EbookRoute.name,
          path: '/ebook',
        );

  static const String name = 'EbookRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i10.ProfilePage]
class ProfileRoute extends _i1.PageRouteInfo<void> {
  const ProfileRoute()
      : super(
          ProfileRoute.name,
          path: '/profile',
        );

  static const String name = 'ProfileRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i7.EbookUploadPage]
class EbookUploadRoute extends _i1.PageRouteInfo<void> {
  const EbookUploadRoute()
      : super(
          EbookUploadRoute.name,
          path: '/ebook/upload',
        );

  static const String name = 'EbookUploadRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i8.EbookInfoPage]
class EbookInfoRoute extends _i1.PageRouteInfo<void> {
  const EbookInfoRoute()
      : super(
          EbookInfoRoute.name,
          path: '/ebook/info',
        );

  static const String name = 'EbookInfoRoute';

  static const _i1.PageInfo<void> page = _i1.PageInfo<void>(name);
}

/// generated route for
/// [_i9.PdfReaderPage]
class PdfReaderRoute extends _i1.PageRouteInfo<PdfReaderRouteArgs> {
  PdfReaderRoute({
    _i2.Key? key,
    required String ebookId,
    List<_i1.PageRouteInfo>? children,
  }) : super(
          PdfReaderRoute.name,
          path: '/ebook/reader/:ebookId',
          args: PdfReaderRouteArgs(
            key: key,
            ebookId: ebookId,
          ),
          rawPathParams: {'ebookId': ebookId},
          children: children,
        );

  static const String name = 'PdfReaderRoute';

  static const _i1.PageInfo<PdfReaderRouteArgs> page =
      _i1.PageInfo<PdfReaderRouteArgs>(name);
}

class PdfReaderRouteArgs {
  const PdfReaderRouteArgs({
    this.key,
    required this.ebookId,
  });

  final _i2.Key? key;

  final String ebookId;

  @override
  String toString() {
    return 'PdfReaderRouteArgs{key: $key, ebookId: $ebookId}';
  }
}
