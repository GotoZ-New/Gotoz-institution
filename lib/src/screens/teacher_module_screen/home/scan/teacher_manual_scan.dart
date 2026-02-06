import 'package:flutter/material.dart';
import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/navigation.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../common_screen/scan_screen/manual_student_id_scan_screen.dart';
import '../../../nanny_screen/main_screen/nanny_main_screen.dart';
import '../complete_scan/complete_scan_screen.dart';

class TeacherManualScanScreen extends StatelessWidget {
  const TeacherManualScanScreen(
      {Key? key,
      this.isClassIn = true,
      required this.classId,
      required this.classNumber})
      : super(key: key);
  final bool isClassIn;
  final String classId;
  final String classNumber;

  @override
  Widget build(BuildContext context) {
    // var studentScanProvider=Provider.of<ScanStudentProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 60,
        title: const Text("Id Scan"),
        elevation: 0.5,
        actions: [
          ShadowContainerIcon(
            onTap: () {
              navigationToScreen(
                  context,
                  CompleteScanScreen(
                    isClassIn: isClassIn,
                    classNumber: classNumber,
                    classId: classId,
                  ));
            },
            iconData: Icons.check,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<TeacherMainProvider>(builder: (context, provider, _) {
              return CustomTextfield(
                  onTap: () {},
                  textCaptialization: TextCapitalization.characters,
                  text: "Enter Id number",
                  onChanged: (value) {
                    provider.idChanged(value);
                  });
            }),
            const Spacer(),
            Consumer<TeacherMainProvider>(builder: (context, provider, _) {
              return CustomButton(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    provider.manualScan(context, isClassIn, classId);
                  },
                  label: "Verify",
                  isEnabled: provider.isStudentVerifyButton,
                  // isEnabled: provider.isVerifyButtonEnabled,
                  verticalPadding: 18,
                  width: SizeConfig.screenWidth);
            }),
            const VerticalBox(height: 150),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
