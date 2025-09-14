import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../core/theme/app_theme.dart';

@RoutePage()
class EbookInfoPage extends StatefulWidget {
  const EbookInfoPage({super.key});

  @override
  State<EbookInfoPage> createState() => _EbookInfoPageState();
}

class _EbookInfoPageState extends State<EbookInfoPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController(text: '产品设计白皮书.pdf');
  final _authorController = TextEditingController(text: '李产品');
  final _tagsController = TextEditingController(text: '产品设计,UI,UX');
  final _descriptionController = TextEditingController(
    text: '包含产品设计的核心原则、流程和案例分析，适合产品经理和设计师阅读。',
  );
  
  String _selectedCategory = 'tech';

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _tagsController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('设置电子书信息'),
        leading: IconButton(
          onPressed: () {
            context.router.maybePop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          TextButton(
            onPressed: _completeUpload,
            child: const Text(
              '完成',
              style: TextStyle(color: AppTheme.ebookColor),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 书名
              _buildFormField(
                label: '电子书名称',
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入电子书名称';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // 作者
              _buildFormField(
                label: '作者',
                controller: _authorController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入作者信息';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // 分类
              _buildCategoryField(),
              
              const SizedBox(height: 20),
              
              // 标签
              _buildFormField(
                label: '标签',
                controller: _tagsController,
                hintText: '多个标签用逗号分隔',
                helperText: '添加相关标签，便于他人查找',
              ),
              
              const SizedBox(height: 20),
              
              // 封面设置
              _buildCoverSection(),
              
              const SizedBox(height: 20),
              
              // 描述
              _buildDescriptionField(),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    String? hintText,
    String? helperText,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            helperText: helperText,
            helperStyle: const TextStyle(
              fontSize: 12,
              color: AppTheme.neutral500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '所属分类',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedCategory,
          decoration: const InputDecoration(
            suffixIcon: Icon(Icons.keyboard_arrow_down),
          ),
          items: const [
            DropdownMenuItem(value: 'tech', child: Text('技术手册')),
            DropdownMenuItem(value: 'product', child: Text('产品白皮书')),
            DropdownMenuItem(value: 'training', child: Text('培训资料')),
            DropdownMenuItem(value: 'report', child: Text('行业报告')),
          ],
          onChanged: (value) {
            setState(() {
              _selectedCategory = value!;
            });
          },
        ),
      ],
    );
  }

  Widget _buildCoverSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '封面设置',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 80,
              height: 112,
              decoration: BoxDecoration(
                color: AppTheme.neutral100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.neutral200),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://picsum.photos/id/24/200/280',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image,
                      color: AppTheme.neutral400,
                      size: 32,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _changeCover,
                icon: const Icon(Icons.upload, size: 18),
                label: const Text('更换封面'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.ebookColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '描述（可选）',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _descriptionController,
          maxLines: 3,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: '简要描述电子书内容...',
            helperText: '最多200字',
            helperStyle: TextStyle(
              fontSize: 12,
              color: AppTheme.neutral500,
            ),
          ),
        ),
      ],
    );
  }

  void _changeCover() {
    // TODO: 实现封面更换功能
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('封面更换功能开发中...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _completeUpload() {
    if (_formKey.currentState!.validate()) {
      // 显示上传成功弹窗
      _showUploadSuccessDialog();
    }
  }

  void _showUploadSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(32),
              ),
              child: const Icon(
                Icons.check,
                color: Colors.green,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '上传成功',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '电子书已成功上传至知识库',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.neutral600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.router.pushNamed('/ebook/reader/1');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.ebookColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('查看电子书'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
