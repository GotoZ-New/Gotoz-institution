import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import 'tab/route_tab_screen.dart';
import 'tab/status_tab_screen.dart';
import 'tab/student_tab_screen.dart';

class DragIcon extends StatelessWidget {
  const DragIcon({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5,
      width: 40,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: const Color.fromRGBO(195, 195, 195, 1)),
    );
  }
}

class TrackTabBar extends StatefulWidget {
  const TrackTabBar({Key? key}) : super(key: key);

  @override
  State<TrackTabBar> createState() => _TrackTabBarState();
}

class _TrackTabBarState extends State<TrackTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TabBar(
          indicatorColor: CustomColor.buttonBackground,
          labelStyle: subTitleStyle(),
          unselectedLabelStyle: subTitleStyle(),
          unselectedLabelColor: const Color.fromRGBO(5, 31, 50, 0.4),
          labelColor: CustomColor.buttonBackground,
          tabs: const [
            Tab(
              text: 'Status',
            ),
            Tab(
              text: 'Students',
            ),
            Tab(
              text: 'Route',
            ),
          ],
          controller: _tabController,
          indicatorSize: TabBarIndicatorSize.tab,
        ),
        SizedBox(
          height: SizeConfig.screenHeight - 200,
          child: TabBarView(
            controller: _tabController,
            children: const [
              StatusScreen(),
              StudentTab(),
              RouteScreen(),
            ],
          ),
        ),
      ],
    );
  }
}
