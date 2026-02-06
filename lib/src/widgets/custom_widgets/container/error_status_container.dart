import 'package:flutter/material.dart';

import '../../../constants/colors.dart';


class ErrorStatusContainer extends StatelessWidget {
  const ErrorStatusContainer({
    Key? key, required this.errorMessage,
  }) : super(key: key);
final String errorMessage;
  @override
  Widget build(BuildContext context) {
    
    return 
              Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CustomColor.errorStatusColor
                        ,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info,
                          color: Colors.red ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          errorMessage.toString()
                        ),
                      ),
                     
                    ],
                  ),);
                
        
  }
}

