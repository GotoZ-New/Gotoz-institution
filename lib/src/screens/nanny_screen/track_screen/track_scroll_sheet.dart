import 'package:flutter/material.dart';

import 'tab_bar_screen.dart';

class TrackScrollSheet extends StatelessWidget {
  const TrackScrollSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.3,
      maxChildSize: 0.8,
      minChildSize: 0.3,
      builder: (BuildContext context, myScrollController) {
        return Container(
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              color: Colors.white),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              children: [
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 16.0),
                    child: DragIcon(),
                  ),
                ),
                SingleChildScrollView(
                  controller: myScrollController,
                  child: const TrackTabBar(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
