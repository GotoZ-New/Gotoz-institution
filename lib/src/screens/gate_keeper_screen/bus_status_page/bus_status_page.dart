import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import 'bus_reached_info_tab.dart';
import 'bus_unreached_info_tab.dart';

class BusStatusScreen extends StatelessWidget {
  const BusStatusScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: CustomColor.backgroundColor,
          appBar: AppBar(
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: CustomColor.backgroundColor,
              title: Text(
                "Bus Info",
                style: headingTextStyle().copyWith(fontSize: 24),
              )),
          body: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(5, 31, 50, 0.08),
                        blurRadius: 15.0,
                        spreadRadius: 5.0,
                        offset: Offset(
                          5.0,
                          5.0,
                        ),
                      )
                    ],
                    borderRadius: BorderRadius.circular(18),
                    color: const Color.fromRGBO(5, 31, 50, 0.05),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.0)),
                      child: TabBar(
                        overlayColor: MaterialStateProperty.all<Color>(
                            Colors.transparent),
                        indicator: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: const Color.fromRGBO(255, 255, 255, 1),
                        ),
                        labelColor: const Color.fromRGBO(5, 31, 50, 1),
                        unselectedLabelColor:
                            const Color.fromRGBO(5, 31, 50, 0.4),
                        tabs: const [
                          Tab(
                            child: Text(
                              "Reached",
                            ),
                          ),
                          Tab(
                            child: Text(
                              "Not reached",
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const Expanded(
                child: TabBarView(
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      BusReachedInfo(),
                      BusNotReachedInfo(),
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}
