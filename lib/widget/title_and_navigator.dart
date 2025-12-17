import 'package:flutter/material.dart';
import '../utils/constraints.dart';
import '../utils/utils.dart';
import 'custom_text.dart';

class TitleAndNavigator extends StatelessWidget {
  const TitleAndNavigator({
    super.key,
    required this.title,
    required this.press,
    this.isSeeAll = true,
  });

  final String title;
  final VoidCallback press;
  final bool isSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: title,
          color: blackColor,
          fontSize: 18.0,
          fontWeight: FontWeight.w800,
          fontFamily: 'Medium600',
        ),
        isSeeAll
            ? GestureDetector(
                onTap: press,
                child:  CustomText(
                  text:  'View All',
                  color: Color(0xFF666666),
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              )
            : const SizedBox(),
        //Utils.horizontalSpace(6),
        //const Icon(Icons.arrow_forward, color: primaryColor),
      ],
    );
  }
}
