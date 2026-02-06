import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../widgets/custom_widgets/app_bar.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../nanny_screen/main_screen/nanny_main_screen.dart';
import 'allocated_screen.dart';
import 'no_allocation_screen/no_allocation_scan_page.dart';

class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<TeacherMainProvider>(context, listen: false)
            .getTeacherProfileAndTodayAttendance(),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Loader(),
            );
          } else {
            if (dataSnapshot.error != null) {
              return const Center(
                child: Text('An error occurred'),
              );
            } else {
              return Consumer<TeacherMainProvider>(
                  builder: (context, pro, child) => DefaultTabController(
                        length: 2,
                        child: SafeArea(
                            child: pro.teacherProfileModel == null
                                ? const SizedBox.shrink()
                                : Scaffold(
                                    backgroundColor: Colors.white,
                                    appBar: appbarWithAction(
                                      context,
                                      pro.teacherProfileModel!.records[0]
                                          .imageFilename,
                                      ShadowContainerIcon(
                                        onTap: () {},
                                        iconData: Iconsax.notification,
                                      ),
                                      isImage: pro.teacherProfileModel!
                                          .records[0].isImage,
                                    ),
                                    body: pro.teacherProfileModel!.records[0]
                                            .isAllocated
                                        ? const AllocatedHomeScreen()
                                        : const NoAllocationScanPage()
                                    // : const NoAllocationScreen()
                                    )),
                      ));
            }
          }
        });
  }
}
