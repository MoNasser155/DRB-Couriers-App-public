import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/custom_snakbar.dart';

class UrlMethods {
  static Future<void> openUrl({
    required String url,
    required BuildContext context,
  }) async {
    final Uri uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalNonBrowserApplication);
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e.toString());
    }
  }

  static Future<void> openPhone({
    required String url,
    required BuildContext context,
  }) async {
    final Uri uri = Uri(path: url, scheme: 'tel');
    try {
      await launchUrl(uri);
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e.toString());
    }
  }

  static Future<void> openEmail({
    required String email,
    required String subject,
    required BuildContext context,
  }) async {
    try {
      String? encodeQueryParameters(Map<String, String> params) {
        return params.entries
            .map(
              (MapEntry<String, String> e) =>
                  '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
            )
            .join('&');
      }

      final Uri url = Uri(
        path: email,
        scheme: 'mailto',
        query: encodeQueryParameters(<String, String>{
          'subject': subject,
          'body': "Dear Drb Team : I have an issue which is\n",
        }),
      );
      await launchUrl(url);
    } catch (e) {
      if (e.toString().contains('Null check operator')) {
        if (context.mounted) {
          showErrorSnackBar(context, 'Something went wrong');
        }
      } else {
        if (context.mounted) showErrorSnackBar(context, e.toString());
      }
    }
  }
}
