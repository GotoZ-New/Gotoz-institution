import 'package:flutter/material.dart';

import '../../../provider/bus_status_provider.dart';
import '../../common_screen/no_records.dart';
import 'bus_reached_info.dart';
import 'bus_reached_info_tab.dart';

class BusNotReachedInfo extends StatefulWidget {
  const BusNotReachedInfo({Key? key}) : super(key: key);

  @override
  State<BusNotReachedInfo> createState() => _BusNotReachedInfoState();
}

class _BusNotReachedInfoState extends State<BusNotReachedInfo> {
  String? institutionId;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      institutionId = await BusStatusProvider().getInstitutionId();
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return institutionId == null
        ? getNotReached(context)
        : StreamBuilder<List<BusModel>>(
            stream: BusStatusProvider().notReachedBus(institutionId),
            builder:
                (BuildContext context, AsyncSnapshot<List<BusModel>> snapshot) {
              if (snapshot.hasError) {
                return const Text('Something went wrong');
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return getNotReached(context);
              }
              return snapshot.data!.isEmpty
                  ? const NoRecordScreen()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return BusInfoCard(
                          busNoInformation: snapshot.data![index].busNo,
                          busDriverInformation:
                              snapshot.data![index].driverName,
                          statusColor: Colors.red,
                          statusicon: Icons.close,
                          status: "Not Reached",
                        );
                      });
            });

    // return Consumer<BusStatusProvider>(builder: (context, pro, child) {
    //   return !pro.isLoading
    //       ? ListView(
    //           physics: const BouncingScrollPhysics(),
    //           scrollDirection: Axis.vertical,
    //           children: [
    //             SizedBox(height: getProportionateScreenHeight(25)),
    // BusInfoCard(
    //   busNoInformation: "12",
    //   busDriverInformation: "Abdul",
    //   statusColor: Colors.red,
    //   statusicon: Icons.close,
    //   status: "Not Reached",
    // ),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //             BusInfoCard(
    //                 busNoInformation: "12",
    //                 busDriverInformation: "Abdul",
    //                 statusColor: Colors.red,
    //                 statusicon: Icons.close,
    //                 status: "Not Reached"),
    //           ],
    //         )
    //       : getNotReached(context);
    // });
  }
}
