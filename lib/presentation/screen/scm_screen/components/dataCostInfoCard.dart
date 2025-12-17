import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/k_images.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';

class DataCostInfoCard extends StatefulWidget {
  final List<DataCostModel> dataList;

  const DataCostInfoCard({super.key, required this.dataList});

  @override
  State<DataCostInfoCard> createState() => _DataCostInfoCardState();
}

class _DataCostInfoCardState extends State<DataCostInfoCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: [
          // Header
          InkWell(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12.0),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.bar_chart, color: blackColor, size: 20),
                  Utils.horizontalSpace(8.0),
                  CustomText(
                    text: 'Data & Cost Info',
                    fontSize: 15.0,
                    fontWeight: FontWeight.w600,
                    color: blackColor,
                  ),
                  Spacer(),
                  Container(
                    padding: Utils.all(value: 2),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child:
                        isExpanded
                            ? CustomImage(path: KImages.arrowUp, height: 18.0)
                            : CustomImage(
                              path: KImages.arrowDown,
                              height: 18.0,
                            ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable Content
          if (isExpanded) ...[
            Container(height: 1, color: borderColor),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children:
                    widget.dataList.asMap().entries.map((entry) {
                      int index = entry.key;
                      DataCostModel data = entry.value;
                      bool isLast = index == widget.dataList.length - 1;

                      return Padding(
                        padding: EdgeInsets.only(bottom: isLast ? 0 : 16.0),
                        child: DataCostRow(
                          dataLabel: data.dataLabel,
                          dataValue: data.dataValue,
                          costLabel: data.costLabel,
                          costValue: data.costValue,
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class DataCostRow extends StatelessWidget {
  final String dataLabel;
  final String dataValue;
  final String costLabel;
  final String costValue;

  const DataCostRow({
    super.key,
    required this.dataLabel,
    required this.dataValue,
    required this.costLabel,
    required this.costValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Data Row
        Row(
          children: [
            SizedBox(
              width: 70,
              child: CustomText(
                text: dataLabel,
                fontSize: 13.0,
                color: Colors.grey.shade600,
              ),
            ),
            CustomText(
              text: ' : ',
              fontSize: 13.0,
              color: Colors.grey.shade600,
            ),
            Expanded(
              child: CustomText(
                text: dataValue,
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: blackColor,
              ),
            ),
          ],
        ),
        Utils.verticalSpace(6.0),
        // Cost Row
        Row(
          children: [
            SizedBox(
              width: 70,
              child: CustomText(
                text: costLabel,
                fontSize: 13.0,
                color: Colors.grey.shade600,
              ),
            ),
            CustomText(
              text: ' : ',
              fontSize: 13.0,
              color: Colors.grey.shade600,
            ),
            Expanded(
              child: CustomText(
                text: costValue,
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: blackColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
