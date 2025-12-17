import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/routes/route_names.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';

class DataViewCard extends StatelessWidget {
  final DataViewModel dataView;

  const DataViewCard({required this.dataView, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, RouteNames.dataViewDetailsScreen);
      },
      child: Container(
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Color(0xFFE5F4FE),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: borderColor
          , width: 1),
        ),
        child: Row(
          children: [
            // Icon
            SizedBox(
              width: 24,
              height: 24,

              child: CustomImage(path: dataView.icon),
            ),
            Utils.horizontalSpace(12.0),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 12,
                            width: 12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(2),
                              ),
                              color: Color(0xFF78C6FF),
                            ),
                          ),
                          Utils.horizontalSpace(6.0),
                          CustomText(
                            text: dataView.title,
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                          ),
                        ],
                      ),
                      Utils.horizontalSpace(4.0),
                      CustomText(
                        text: dataView.subtitle,
                        fontSize: 10.0,
                        color: dataView.subtitleColor,
                      ),
                    ],
                  ),
                  Utils.verticalSpace(4.0),
                  Row(
                    children: [
                      CustomText(
                        text: 'Data 1:',
                        fontSize: 12.0,
                        color: Colors.grey.shade600,
                      ),
                      Utils.horizontalSpace(6.0),
                      CustomText(
                        text: dataView.data1Value,
                        fontSize: 12.0,
                        fontWeight: FontWeight.w500,
                        color: blackColor,
                      ),
                    ],
                  ),
                  Utils.verticalSpace(2.0),
                  Row(
                    children: [
                      CustomText(
                        text: 'Data 2 :',
                        fontSize: 12.0,
                        color: Colors.grey.shade600,
                      ),
                      Utils.horizontalSpace(6.0),
                      CustomText(
                        text: dataView.data2Value,
                        fontSize: 12.0,
                        fontWeight: FontWeight.w500,
                        color: blackColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow or Indicator
            Icon(Icons.chevron_right, color: Color(0xFF646984), size: 24),
          ],
        ),
      ),
    );
  }
}
