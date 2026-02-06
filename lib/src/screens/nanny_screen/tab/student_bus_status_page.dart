import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../provider/attendance/qr_scan_provider.dart';
import 'bus_in.dart';
import 'bus_out.dart';

class StudentBusStatus extends StatelessWidget {
  const StudentBusStatus({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<QRScanProvider>().changeScanStatus(true);
        Navigator.pop(context);
        return true;
      },
      child: DefaultTabController(
        length: 2,
        child: SafeArea(
          child: Provider.of<InternetConnectionStatus>(context) ==
                  InternetConnectionStatus.disconnected
              ? const NoInternetScreen()
              : Scaffold(
                  backgroundColor: CustomColor.backgroundColor,
                  appBar: AppBar(
                      elevation: 0,
                      leading: InkWell(
                          onTap: () {
                            context
                                .read<QRScanProvider>()
                                .changeScanStatus(true);
                            Navigator.pop(context);
                          },
                          child: const Icon(Icons.arrow_back_rounded)),
                      // automaticallyImplyLeading: false,
                      backgroundColor: CustomColor.backgroundColor,
                      title: InkWell(
                        onTap: () {
                          // Provider.of<NannyProvider>(context,listen: false).studentBusinBusOutStatus();
                        },
                        child: Text(
                          "Id Scan",
                          style: headingTextStyle().copyWith(fontSize: 18),
                        ),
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
                                      "Bus In",
                                    ),
                                  ),
                                  Tab(
                                    child: Text(
                                      "Bus Out",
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
                              StudentBusInCard(),
                              StudentBusOutCard(),
                            ]),
                      )
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
