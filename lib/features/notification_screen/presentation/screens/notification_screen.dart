import 'package:courier_app/features/notification_screen/presentation/widgets/notification_screen_body.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const SafeArea(child: NotificationScreenBody()));
  }
}
