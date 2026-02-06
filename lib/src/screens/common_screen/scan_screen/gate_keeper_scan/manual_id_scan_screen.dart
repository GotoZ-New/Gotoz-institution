import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../../../constants/text_style.dart';
import '../../../../helper/utils/navigation.dart';
import '../../../../provider/attendance/manual_scan_provider.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../no_internet_screen.dart';
import '../qr_code_scan_screen.dart';
import 'manual_bus_id_tab.dart';
import 'manual_student_id_tab.dart';

class GateKeeperManualIDScan extends StatelessWidget {
  const GateKeeperManualIDScan({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    return
        // !internetConnectivityProvider.isNetworkAvailable
        //     ? const NoInternetScreen()
        //     :
        WillPopScope(
      onWillPop: () async {
        await replacementScreen(context, const QRScanner());
        return true;
      },
      child: Provider.of<InternetConnectionStatus>(context) ==
              InternetConnectionStatus.disconnected
          ? const NoInternetScreen()
          : DefaultTabController(
              length: 2,
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  elevation: 0,
                  automaticallyImplyLeading: false,
                  backgroundColor: Colors.white,
                  flexibleSpace: SafeArea(
                    child: Container(
                      padding: const EdgeInsets.only(right: 16),
                      child: Row(
                        children: <Widget>[
                          IconButton(
                            onPressed: () {
                              Provider.of<ManualScanProvider>(context,
                                      listen: false)
                                  .isVerifyBusTabButtonEnabled = false;
                              Provider.of<ManualScanProvider>(context,
                                      listen: false)
                                  .isVerifyStudentTabButtonEnabled = false;
                              replacementScreen(context, const QRScanner());
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Id Scan",
                            style: headingTextStyle().copyWith(fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                body: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Column(
                    children: [
                      const VerticalBox(height: 20),
                      Container(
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
                                    "Scan Bus",
                                  ),
                                ),
                                Tab(
                                  child: Text(
                                    "Scan Student",
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: TabBarView(
                            physics: NeverScrollableScrollPhysics(),
                            children: [ManualBusIdTab(), ManualStudentIdTab()]),
                      )
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
