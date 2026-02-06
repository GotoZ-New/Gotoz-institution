import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    Provider.of<NotificationProvider>(context, listen: false).initialize();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Consumer<NotificationProvider>(
      builder: (context, model, _) =>
          Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton(
            onPressed: () => model.instantNofitication(),
            child: const Text('Instant Notification')),
        ElevatedButton(
            onPressed: () => model.imageNotification(),
            child: const Text('Image Notification')),
        ElevatedButton(
            onPressed: () => model.cancelNotification(),
            child: const Text('Cancel Notification')),
      ]),
    )));
  }
}
