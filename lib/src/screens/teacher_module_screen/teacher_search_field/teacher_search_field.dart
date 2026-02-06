import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../constants/api_url.dart';
import '../../../constants/colors.dart';
import '../../../constants/local_storage_constant.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../home/scan/teacher_qr_scan_screen.dart';

class TeacherSearchField extends StatefulWidget {
  const TeacherSearchField({
    super.key,
    required this.isClassin,
    required this.present,
    required this.absent,
  });
  final bool isClassin;
  final int present;
  final int absent;
  //  final bool absent;

  @override
  State<TeacherSearchField> createState() => _TeacherSearchFieldState();
}

class _TeacherSearchFieldState extends State<TeacherSearchField> {
  @override
  Widget build(BuildContext context) {
    var total = widget.present + widget.absent;
    return Scaffold(
      backgroundColor: const Color.fromRGBO(
        255,
        255,
        255,
        1,
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: InkWell(
            onTap: () {
              Provider.of<TeacherMainProvider>(context, listen: false)
                  .otherClass();
            },
            child: const Text("Scan ID for")),
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            right: getProportionateScreenWidth(16),
            left: getProportionateScreenWidth(16)),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const VerticalBox(height: 15),
              InkWell(
                onTap: () async {
                  FlutterSecureStorage secureStorage =
                      const FlutterSecureStorage();
                  var classId = await secureStorage.read(
                      key: LocalStorageConstant.classId);
                  var classNumber = await secureStorage.read(
                      key: LocalStorageConstant.classNumber);

                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TeacherQRScanScreen(
                              isClassIn: widget.isClassin,
                              classId: classId.toString(),
                              classNumber: classNumber.toString())));
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: CustomColor.backgroundColor,
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "My Classroom",
                              style: headingTextStyle().copyWith(fontSize: 14),
                            ),
                            const VerticalBox(height: 8),
                            Text(
                              " $total students ",
                              style: subTitleStyle().copyWith(fontSize: 14),
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Color.fromRGBO(5, 31, 50, 1),
                          size: 14,
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const VerticalBox(height: 33),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                        height: getProportionateScreenHeight(5),
                        color: const Color.fromRGBO(5, 31, 50, 0.3)),
                  ),
                  const HorizontalBox(width: 15),
                  Text(
                    "or",
                    style: subTitleStyle()
                        .copyWith(color: const Color.fromRGBO(5, 31, 50, 0.3)),
                  ),
                  const HorizontalBox(width: 15),
                  Expanded(
                    child: Divider(
                        height: getProportionateScreenHeight(5),
                        color: const Color.fromRGBO(5, 31, 50, 0.3)),
                  ),
                ],
              ),
              const VerticalBox(height: 33),

              Consumer<TeacherMainProvider>(
                  builder: (context, provider, child) {
                return CustomDropDownSearchableField(
                  listViewDatas: provider.searchClassList,
                  dropDownEditingController: provider.otherClassController,
                  searchBarHintText: "Type here",
                  searchBarLabel: "School",
                  onChanged: (value) {
                    provider.onItemChanged(value!);
                  },
                  onTap: (index) {
                    provider.onTap(index);
                  },
                  isClassIn: widget.isClassin,
                );
              })

              // CustomDropDownSearchableField(
              //   isClassIn: widget.isClassin,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomDropDownSearchableField extends StatefulWidget {
  const CustomDropDownSearchableField({
    Key? key,
    required this.dropDownEditingController,
    required this.searchBarHintText,
    required this.searchBarLabel,
    required this.onChanged,
    required this.listViewDatas,
    required this.onTap,
    required this.isClassIn,
  }) : super(key: key);
  final TextEditingController dropDownEditingController;
  final String searchBarHintText;
  final String searchBarLabel;
  final Function(String?)? onChanged;
  final List listViewDatas;
  final Function(int?)? onTap;
  final bool isClassIn;

  @override
  State<CustomDropDownSearchableField> createState() =>
      _CustomDropDownSearchableFieldState();
}

class _CustomDropDownSearchableFieldState
    extends State<CustomDropDownSearchableField> {
  bool isCollapsed = true;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Provider.of<TeacherMainProvider>(context, listen: false)
          .otherClass();
      Provider.of<TeacherMainProvider>(context, listen: false).loadData();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TeacherMainProvider>(builder: (context, value, _) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.searchBarLabel,
            style: subTitleStyle()
                .copyWith(fontSize: getProportionateScreenWidth(16)),
          ),
          const VerticalBox(height: 12),
          SizedBox(
            height: 50,
            child: TextFormField(
                controller: widget.dropDownEditingController,
                onTap: () {
                  setState(() {
                    if (!isCollapsed) {
                      isCollapsed = true;
                    }
                  });
                },
                decoration: InputDecoration(
                    hintText: widget.searchBarHintText,
                    hintStyle: subTitleStyle().copyWith(fontSize: 16),
                    isDense: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: CustomColor.textFieldBorderColor)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.black, width: 1.5)),
                    fillColor: CustomColor.textFieldDisabledColor,
                    suffixIcon: InkWell(
                        onTap: () {
                          setState(() {
                            isCollapsed = !isCollapsed;
                          });
                        },
                        child: isCollapsed
                            ? const RotatedBox(
                                quarterTurns: 2,
                                child: Icon(
                                  Iconsax.arrow_down_1,
                                  color: Colors.black,
                                ))
                            : const Icon(
                                Iconsax.arrow_down_1,
                                color: Colors.black,
                              ))),
                cursorWidth: 1.2,
                cursorColor: Colors.black,
                onChanged: widget.onChanged),
          ),
          isCollapsed
              ? ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: 35.0,
                    maxHeight: getProportionateScreenHeight(180),
                  ),
                  child: widget.listViewDatas.isNotEmpty
                      ? Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: CustomColor.buttonBackground,
                                  width: 1.5)),
                          child: Scrollbar(
                            radius: const Radius.circular(12),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: widget.listViewDatas.length,
                              itemBuilder: ((context, index) => Padding(
                                    padding: const EdgeInsets.only(
                                        left: 16, top: 20, bottom: 10),
                                    child: GestureDetector(
                                      onTap: () {
                                        widget.onTap!(index);
                                        // provider.onTap(index);
                                        setState(() {
                                          isCollapsed = !isCollapsed;
                                        });
                                      },
                                      child: InkWell(
                                        onTap: (value
                                                        .teacherSearchableModel!
                                                        .records[index]
                                                        .isScanned ==
                                                    true &&
                                                widget.isClassIn)
                                            ? () {}
                                            : () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            TeacherQRScanScreen(
                                                              isClassIn: widget
                                                                  .isClassIn,
                                                              classId: value
                                                                  .teacherSearchableModel!
                                                                  .records[
                                                                      index]
                                                                  .id
                                                                  .toString(),
                                                              classNumber: value
                                                                  .teacherSearchableModel!
                                                                  .records[
                                                                      index]
                                                                  .classNumber
                                                                  .toString(),
                                                            )));
                                                setState(() {
                                                  isCollapsed = !isCollapsed;
                                                });
                                              },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: value
                                                          .teacherSearchableModel!
                                                          .records[index]
                                                          .isScanned ==
                                                      true
                                                  ? const Color.fromRGBO(
                                                      5, 31, 50, 0.04)
                                                  : Colors.white),
                                          child: Padding(
                                            padding: const EdgeInsets.all(.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  widget.listViewDatas[index],
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      fontSize:
                                                          getProportionateScreenWidth(
                                                              16),
                                                      fontWeight:
                                                          FontWeight.w400),
                                                ),
                                                value
                                                            .teacherSearchableModel!
                                                            .records[index]
                                                            .isScanned ==
                                                        true
                                                    ? value
                                                                .teacherSearchableModel!
                                                                .records[index]
                                                                .teacherDetails!
                                                                .isImage ==
                                                            true
                                                        ? CircleAvatar(
                                                            radius: 12,
                                                            backgroundImage: NetworkImage(APIUrl
                                                                    .imageBaseUrl +
                                                                value
                                                                    .teacherSearchableModel!
                                                                    .records[
                                                                        index]
                                                                    .teacherDetails!
                                                                    .imageFilename
                                                                    .toString()),
                                                          )
                                                        : const SizedBox()
                                                    : const SizedBox()
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                        )
                      : Container(
                          width: SizeConfig.screenWidth,
                          margin: const EdgeInsets.only(top: 0),
                          padding: const EdgeInsets.only(
                              left: 16, top: 10, bottom: 10),
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: CustomColor.buttonBackground,
                                  width: 1.5)),
                          child: Text(
                            "No records",
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: getProportionateScreenWidth(16),
                                fontWeight: FontWeight.w400),
                          )))
              : const SizedBox.shrink()
        ],
      );
    });
  }
}
