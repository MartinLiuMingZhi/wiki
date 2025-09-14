import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';

@RoutePage()
class PdfReaderPage extends StatefulWidget {
  final String ebookId;
  
  const PdfReaderPage({
    super.key,
    @PathParam('ebookId') required this.ebookId,
  });

  @override
  State<PdfReaderPage> createState() => _PdfReaderPageState();
}

class _PdfReaderPageState extends State<PdfReaderPage> {
  bool _showControls = true;
  bool _isBookmarked = false;
  int _currentPage = 1;
  final int _totalPages = 24;
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.neutral200,
      body: Stack(
        children: [
          // PDF内容区域
          GestureDetector(
            onTap: _toggleControls,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: Transform.scale(
                  scale: _scale,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    constraints: const BoxConstraints(maxWidth: 600),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/id/24/800/1000',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 400,
                            child: const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.picture_as_pdf,
                                    size: 64,
                                    color: AppTheme.neutral400,
                                  ),
                                  SizedBox(height: 16),
                                  Text(
                                    'PDF加载中...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppTheme.neutral500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // 顶部工具栏
          if (_showControls)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          context.router.maybePop();
                        },
                        icon: const Icon(Icons.arrow_back),
                        color: AppTheme.textPrimary,
                      ),
                      Expanded(
                        child: Text(
                          '产品设计白皮书.pdf',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        onPressed: _toggleBookmark,
                        icon: Icon(
                          _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: _isBookmarked ? Colors.amber : AppTheme.textPrimary,
                        ),
                      ),
                      IconButton(
                        onPressed: _shareDocument,
                        icon: const Icon(Icons.share),
                        color: AppTheme.textPrimary,
                      ),
                      IconButton(
                        onPressed: _showMoreOptions,
                        icon: const Icon(Icons.more_vert),
                        color: AppTheme.textPrimary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          
          // 底部控制栏
          if (_showControls)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      // 上一页按钮
                      IconButton(
                        onPressed: _currentPage > 1 ? _previousPage : null,
                        icon: const Icon(Icons.skip_previous),
                        color: _currentPage > 1 ? AppTheme.textPrimary : AppTheme.neutral400,
                      ),
                      
                      // 缩放控制
                      Row(
                        children: [
                          IconButton(
                            onPressed: _zoomOut,
                            icon: const Icon(Icons.zoom_out),
                            color: AppTheme.textPrimary,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.neutral100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${_currentPage} / $_totalPages',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: _zoomIn,
                            icon: const Icon(Icons.zoom_in),
                            color: AppTheme.textPrimary,
                          ),
                        ],
                      ),
                      
                      const Spacer(),
                      
                      // 下一页按钮
                      IconButton(
                        onPressed: _currentPage < _totalPages ? _nextPage : null,
                        icon: const Icon(Icons.skip_next),
                        color: _currentPage < _totalPages ? AppTheme.textPrimary : AppTheme.neutral400,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isBookmarked ? '已添加书签' : '已移除书签'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _shareDocument() {
    // TODO: 实现分享功能
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('分享功能开发中...'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.search),
              title: const Text('搜索'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 实现搜索功能
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('目录'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 实现目录功能
              },
            ),
            ListTile(
              leading: const Icon(Icons.bookmark),
              title: const Text('书签列表'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 实现书签列表
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('阅读设置'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 实现阅读设置
              },
            ),
          ],
        ),
      ),
    );
  }

  void _previousPage() {
    if (_currentPage > 1) {
      setState(() {
        _currentPage--;
      });
    }
  }

  void _nextPage() {
    if (_currentPage < _totalPages) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _zoomIn() {
    setState(() {
      _scale = (_scale + 0.1).clamp(0.5, 3.0);
    });
  }

  void _zoomOut() {
    setState(() {
      _scale = (_scale - 0.1).clamp(0.5, 3.0);
    });
  }
}
