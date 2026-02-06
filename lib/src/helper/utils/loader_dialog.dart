import 'package:flutter/material.dart';

import '../../widgets/custom_widgets/loaders/loader.dart';

loaderDialog(context) {
  return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Loader(),
              ],
            ),
          ),
        );
      });
}
