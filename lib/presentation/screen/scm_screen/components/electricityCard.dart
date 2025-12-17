import 'package:flutter/material.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_text.dart';

class ElectricityCard extends StatelessWidget {
  final String totalPower;
  final bool isSourceView;
  final Function(bool) onToggle;

  const ElectricityCard({
    super.key,
    required this.totalPower,
    required this.isSourceView,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: 'Electricity',
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
          color: sTextColor,
        ),
        Utils.verticalSpace(10.0),
        Container(height: 1, color: borderColor),
        Utils.verticalSpace(12.0),
        // Circular Progress
        SizedBox(
          width: 150,
          height: 150,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 150,
                height: 150,
                child: CircularProgressIndicator(
                  value: 1.0,
                  strokeWidth: 12.0,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF398FC9)),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Total Power',
                    fontSize: 12.0,
                    color: tTextColor,
                  ),
                  Utils.verticalSpace(4.0),
                  CustomText(
                    text: totalPower,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: tTextColor,
                  ),
                ],
              ),
            ],
          ),
        ),

        Utils.verticalSpace(12.0),

        // Source/Load Toggle
        Container(
          padding: EdgeInsets.all(4.0),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(true),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    decoration: BoxDecoration(
                      color: isSourceView ? primaryColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    alignment: Alignment.center,
                    child: CustomText(
                      text: 'Source',
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: isSourceView ? Colors.white : Colors.grey.shade700,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(false),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    decoration: BoxDecoration(
                      color: !isSourceView ? primaryColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    alignment: Alignment.center,
                    child: CustomText(
                      text: 'Load',
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color:
                          !isSourceView ? Colors.white : Colors.grey.shade700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
