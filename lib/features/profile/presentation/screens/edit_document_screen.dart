import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import '../widgets/edit_document_body.dart';

class EditDocumentScreen extends StatelessWidget {
  const EditDocumentScreen({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: title, showBackButton: true),
      body: EditDocumentBody(),
    );
  }
}
