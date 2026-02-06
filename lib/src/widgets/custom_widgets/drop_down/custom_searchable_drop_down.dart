import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../box/vertical_box.dart';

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
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, provider, _) {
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
                                      child: Text(
                                        widget.listViewDatas[index],
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontSize:
                                                getProportionateScreenWidth(16),
                                            fontWeight: FontWeight.w400),
                                      )))),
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
