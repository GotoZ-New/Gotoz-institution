import 'package:flutter/material.dart';

Future<dynamic> gpsDisabledDialog(BuildContext context) {
  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Can't get current location"),
          content: const Text('Please make sure you enable GPS and try again'),
          actions: <Widget>[
            TextButton(
                child: const Text('Ok'),
                onPressed: () {
                  Navigator.of(context).pop();
                })
          ],
        );
      });
}
