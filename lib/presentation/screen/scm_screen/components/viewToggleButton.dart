import 'package:flutter/material.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/k_images.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';
class ViewToggleButton extends StatelessWidget {
  final bool isDataView;
  final Function(bool) onToggle;

  const ViewToggleButton({
    super.key,
    required this.isDataView,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.symmetric(h: 24.0),
      child: Container(
        decoration: BoxDecoration(
          color: whiteColor,
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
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
                      CustomImage(
                        path: KImages.roundIcon,
                        height: 14.0,
                        color: isDataView ? primaryColor : borderColor,
                      ),
                      Utils.horizontalSpace(8.0),
                      CustomText(
                        text: 'Data View',
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                        color: isDataView ? primaryColor : borderColor,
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
                  decoration: BoxDecoration(),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomImage(
                        path: KImages.roundIcon,
                        height: 16.0,
                        color: isDataView ? borderColor : primaryColor,
                      ),
                      Utils.horizontalSpace(8.0),
                      CustomText(
                        text: 'Revenue View',
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: isDataView ? borderColor : primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}