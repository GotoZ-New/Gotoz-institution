import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/attendance/manual_scan_provider.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/button/custom_button.dart';
import '../manual_student_id_scan_screen.dart';

class ManualBusIdTab extends StatelessWidget {
  const ManualBusIdTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const VerticalBox(height: 50),
        Consumer<ManualScanProvider>(builder: (context, provider, _) {
          return CustomTextfield(
              onTap: () {},
              textCaptialization: TextCapitalization.characters,
              text: "Enter Id number",
              onChanged: (value) {
                provider.nannyIdChanged(value);
              });
        }),
        const Spacer(),
        Consumer<ManualScanProvider>(builder: (context, pro, _) {
          return CustomButton(
              onTap: () {
                pro.gateKeeperBusScan(context);
              },
              label: "Verify",
              isEnabled: pro.isVerifyBusTabButtonEnabled,
              verticalPadding: 16,
              width: MediaQuery.of(context).size.width);
        }),
        const VerticalBox(height: 50),
        const Spacer(),
      ],
    );
  }
}
