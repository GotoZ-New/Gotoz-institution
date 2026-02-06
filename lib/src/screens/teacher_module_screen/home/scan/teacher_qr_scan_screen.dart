import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/navigation.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../provider/teacher_provider/teacher_qr_scan_provider.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import '../../../nanny_screen/main_screen/nanny_main_screen.dart';
import '../complete_scan/complete_scan_screen.dart';
import 'teacher_manual_scan.dart';

class TeacherQRScanScreen extends StatefulWidget {
  const TeacherQRScanScreen(
      {super.key,
      this.isClassIn = true,
      required this.classId,
      required this.classNumber});
  final bool isClassIn;
  final String classId;
  final String classNumber;

  @override
  State<TeacherQRScanScreen> createState() => _TeacherQRScanScreenState();
}

class _TeacherQRScanScreenState extends State<TeacherQRScanScreen> {
  late MobileScannerController cameraController;
  bool isStarted = true;
  @override
  void initState() {
    cameraController = MobileScannerController();
    super.initState();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            body: Stack(
              children: [
                Consumer<TeacherQRScanProvider>(
                    builder: (context, provider, _) {
                  return MobileScanner(
                      controller: cameraController,
                      onDetect: (capture) async {
                        final List<Barcode> barcodes = capture.barcodes;
                        if (barcodes.isEmpty) return;
                        final barcode = barcodes.first;
                        if (isStarted) {
                          try {
                            setState(() {
                              isStarted = false;
                            });
                            await provider.qrScan(barcode, context,
                                widget.isClassIn, widget.classId);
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Colors.white,
                                )),
                            const TitleTextWidget(
                              title: "Id Scan",
                              textColor: Colors.white,
                            )
                          ],
                        ),
                        ShadowContainerIcon(
                          onTap: () {
                            navigationToScreen(
                                context,
                                CompleteScanScreen(
                                  isClassIn: widget.isClassIn,
                                  classNumber: widget.classNumber,
                                  classId: widget.classId,
                                ));
                          },
                          iconData: Icons.check,
                        )
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          isStarted
                              ? const SizedBox.shrink()
                              : SizedBox(
                                  height: 60,
                                  child: CustomButton(
                                      textColor: Colors.white,
                                      backgroundColor: Colors.transparent,
                                      borderColor: Colors.white,
                                      onTap: () {
                                        setState(() {
                                          // if (isStarted) {}
                                          isStarted = !isStarted;
                                        });
                                      },
                                      label: "Scan QR Code",
                                      isEnabled: true,
                                      verticalPadding: 16,
                                      width: MediaQuery.of(context).size.width),
                                ),
                          const VerticalBox(height: 12),
                          SizedBox(
                            height: getProportionateScreenHeight(60),
                            child: Consumer<TeacherMainProvider>(
                                builder: (context, pro, _) {
                              return CustomButton(
                                  textColor: Colors.black,
                                  backgroundColor: Colors.white,
                                  borderColor: Colors.white,
                                  onTap: () {
                                    pro.reset;
                                    navigationToScreen(
                                        context,
                                        TeacherManualScanScreen(
                                          isClassIn: widget.isClassIn,
                                          classId: widget.classId,
                                          classNumber: widget.classNumber,
                                        ));
                                  },
                                  label: "Enter ID manually",
                                  isEnabled: true,
                                  verticalPadding: 16,
                                  width: MediaQuery.of(context).size.width);
                            }),
                          ),
                        ],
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
