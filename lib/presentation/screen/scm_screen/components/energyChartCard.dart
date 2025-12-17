import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_text.dart';

class EnergyChartCard extends StatelessWidget {
  final String title;
  final String totalValue;
  final List<EnergyDataModel> dataList;

  const EnergyChartCard({
    super.key,
    required this.title,
    required this.totalValue,
    required this.dataList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Utils.symmetric(h: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Utils.verticalSpace(10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CustomText(
                text: title,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
                color: tTextColor,
              ),
              CustomText(
                text: totalValue,
                fontSize: 32.0,
                fontWeight: FontWeight.w600,
                color: tTextColor,
              ),
            ],
          ),

          Utils.verticalSpace(16.0),

          // Data List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: dataList.length,
            itemBuilder: (context, index) {
              final item = dataList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: EnergyDataRow(
                  label: item.label,
                  date: item.date,
                  cost: item.cost,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Energy Data Row Widget
class EnergyDataRow extends StatelessWidget {
  final String label;
  final String date;
  final String cost;

  const EnergyDataRow({
    super.key,
    required this.label,
    required this.date,
    required this.cost,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Utils.all(value: 8.0),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Row(
        children: [
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.circle, size: 8, color: primaryColor),
                  Utils.verticalSpace(8.0),
                  CustomText(
                    text: label,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                    color: tTextColor,
                  ),
                ],
              ),
            ],
          ),
          Utils.horizontalSpace(12.0),
          Container(width: 1, height: 40, color: borderColor),
          Utils.horizontalSpace(12.0),
          // Date and Cost
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomText(
                      text: 'Date : ',
                      fontSize: 11.0,
                      color: Colors.grey.shade600,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      color: tTextColor,
                    ),
                  ],
                ),
                Utils.verticalSpace(2.0),
                Row(
                  children: [
                    CustomText(
                      text: 'Cost : ',
                      fontSize: 11.0,
                      color: Colors.grey.shade600,
                    ),
                    CustomText(
                      text: cost,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      color: tTextColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
