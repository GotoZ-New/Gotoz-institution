import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    Key? key, required this.icon, required this.label, required this.onTap,

  }) : super(key: key);
  final IconData icon;
  final String label;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap:(){
    
        onTap();
        },
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical:getProportionateScreenHeight(16)),
          child: Row(
            children: [
              SizedBox(width: getProportionateScreenWidth(18.5),),
              Icon(icon,color: CustomColor.buttonBackground),
              SizedBox(width: getProportionateScreenWidth(17.5),),
              Text(label,style:headingTextStyle().copyWith(fontWeight: FontWeight.w400,fontSize: getProportionateScreenWidth(16),)),
            ],
          ),
        ),
      ),
    );
  }
}
