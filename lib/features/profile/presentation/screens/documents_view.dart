import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import '../widgets/document_body.dart';

class DocumentsView extends StatelessWidget {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Documents', showBackButton: true),
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: DocumentsBody(),
    );
  }
}
