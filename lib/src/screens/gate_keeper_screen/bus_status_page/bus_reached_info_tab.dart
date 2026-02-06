import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/bus_status_provider.dart';
import '../../../widgets/custom_widgets/shimmer/shimmer.dart';
import '../../common_screen/no_records.dart';
import 'bus_reached_info.dart';

class BusReachedInfo extends StatefulWidget {
  const BusReachedInfo({Key? key}) : super(key: key);

  @override
  State<BusReachedInfo> createState() => _BusReachedInfoState();
}

class _BusReachedInfoState extends State<BusReachedInfo> {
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
            stream: BusStatusProvider().reachedBus(institutionId),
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
                          statusColor: CustomColor.greenColor,
                          statusicon: Icons.check,
                          status: "Reached",
                        );
                      });
            });
  }
}

Shimmer getNotReached(BuildContext context) {
  SizeConfig().init(context);

  return Shimmer.fromColors(
      child: ListView.builder(
        itemCount: 4,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: EdgeInsets.only(
                right: 16,
                left: 16,
                bottom: getProportionateScreenHeight(16),
                top: getProportionateScreenHeight(20)),
            child: Container(
              height: getProportionateScreenHeight(102),
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: CustomColor.backgroundColor,
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(5, 31, 50, 0.08),
                    blurRadius: 15.0,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!);
}
