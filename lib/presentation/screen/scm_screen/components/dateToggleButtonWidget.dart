import 'package:flutter/material.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_text.dart';

class DateToggleButton extends StatelessWidget {
  final bool isTodayData;
  final Function(bool) onToggle;

  const DateToggleButton({
    super.key,
    required this.isTodayData,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => onToggle(true),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10.0),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.circle,
                    size: 10.0,
                    color: isTodayData ? primaryColor : borderColor,
                  ),
                  Utils.horizontalSpace(6.0),
                  CustomText(
                    text: 'Today Data',
                    fontSize: 14.0,
                    color: isTodayData ? primaryColor : borderColor,
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => onToggle(false),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10.0),

              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.circle,
                    size: 10.0,
                    color: isTodayData ? borderColor : primaryColor,
                  ),
                  Utils.horizontalSpace(6.0),
                  CustomText(
                    text: 'Custom Date Data',
                    fontSize: 14.0,
                    color: isTodayData ? borderColor : primaryColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
