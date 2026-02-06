import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/helper/utils/navigation.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:locus_school/src/screens/nanny_screen/tab/student_bus_status_page.dart';
// import 'package:locus_school/src/screens/nanny_screen/tab/bus_status_page.dart';
import 'package:locus_school/src/widgets/custom_widgets/button/custom_button.dart';
import 'package:locus_school/src/widgets/custom_widgets/text/title_text.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../../helper/utils/size_config.dart';
import '../../../provider/attendance/manual_scan_provider.dart';
import '../../../provider/attendance/qr_scan_provider.dart';
import 'nanny_manual_scan.dart';

class NannyQRScanner extends StatefulWidget {
  const NannyQRScanner({Key? key, this.isStudent = true}) : super(key: key);
  final bool isStudent;
  @override
  State<NannyQRScanner> createState() => _NannyQRScannerState();
}

class _NannyQRScannerState extends State<NannyQRScanner>
    with WidgetsBindingObserver {
  bool isStarted = true;
  @override
  void initState() {
    context.read<QRScanProvider>().controller = MobileScannerController();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<QRScanProvider>().changeScanStatus(true);
    });
    WidgetsBinding.instance.addObserver(this);

    super.initState();
  }

  @override
  void dispose() {
    var qr = context.read<QRScanProvider>().controller;
    qr = MobileScannerController();
    qr.dispose();
    // context.read<QRScanProvider>().controller = MobileScannerController().dispose();
    WidgetsBinding.instance.removeObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<QRScanProvider>(context, listen: false).controller.dispose();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            body: Stack(
              children: [
                Consumer<QRScanProvider>(builder: (context, provider, _) {
                  return MobileScanner(
                      controller: context.read<QRScanProvider>().controller,
                      onDetect: (capture) async {
                        final List<Barcode> barcodes = capture.barcodes;
                        if (barcodes.isEmpty) return;
                        final barcode = barcodes.first;
                        if (provider.isStarted) {
                          try {
                            provider.changeScanStatus(false);
                            await provider.qrScan(
                                barcode,
                                context,
                                widget.isStudent,
                                context.read<QRScanProvider>().controller);
                          } catch (e) {
                            debugPrint(e.toString());
                          }
                        }
                      });
                }),
                QRScannerOverlay(overlayColour: Colors.black.withOpacity(0.5)),
                SafeArea(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          right: getProportionateScreenWidth(16)),
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: () {
                                context
                                    .read<QRScanProvider>()
                                    .controller
                                    .dispose();
                                Navigator.pop(context);
                              },
                              icon: const Icon(
                                Icons.arrow_back_rounded,
                                color: Colors.white,
                              )),
                          const TitleTextWidget(
                            title: "Id Scan",
                            textColor: Colors.white,
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              context
                                  .read<QRScanProvider>()
                                  .changeScanStatus(false);

                              navigationToScreen(
                                  context, const StudentBusStatus());
                            },
                            child: Container(
                              height: getProportionateScreenHeight(50),
                              width: getProportionateScreenWidth(50),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white),
                              child: const Icon(Iconsax.user_tick),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      child: SizedBox(
                        height: getProportionateScreenHeight(60),
                        child: CustomButton(
                            textColor: Colors.black,
                            backgroundColor: Colors.white,
                            borderColor: Colors.white,
                            onTap: () {
                              context
                                  .read<QRScanProvider>()
                                  .changeScanStatus(false);

                              context.read<ManualScanProvider>().removeState();
                              navigationToScreen(
                                  context, const NannyManualStudentIdScan());
                            },
                            label: "Enter ID manually",
                            isEnabled: true,
                            verticalPadding: 16,
                            width: MediaQuery.of(context).size.width),
                      )),
                )
              ],
            ),
          );
  }
}

class QRScannerOverlay extends StatelessWidget {
  const QRScannerOverlay({Key? key, required this.overlayColour})
      : super(key: key);

  final Color overlayColour;

  @override
  Widget build(BuildContext context) {
    double scanArea = (MediaQuery.of(context).size.width < 400 ||
            MediaQuery.of(context).size.height < 400)
        ? 200.0
        : 330.0;
    return Stack(children: [
      ColorFiltered(
        colorFilter: ColorFilter.mode(overlayColour, BlendMode.srcOut),
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                  color: Colors.red, backgroundBlendMode: BlendMode.dstOut),
            ),
            Align(
              alignment: Alignment.center,
              child: Container(
                height: scanArea,
                width: scanArea,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    ]);
  }
}
