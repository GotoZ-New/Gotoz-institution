import 'package:flutter/material.dart';

navigationToScreen(BuildContext context, Widget screen) {
  Navigator.of(context).push(MaterialPageRoute(builder: (context) => screen));
}

replacementScreen(BuildContext context, Widget screen) {
  try {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (context) => screen));
  } catch (e) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => screen));
  }
}

removeAllScreenFromStack(BuildContext context, Widget screen) {
  Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => screen), (Route route) => false);
}
