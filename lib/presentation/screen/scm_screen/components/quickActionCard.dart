import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/routes/route_names.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';

class QuickActionCard extends StatelessWidget {
  final ActionCardModel actionCardModel;

  const QuickActionCard({super.key, required this.actionCardModel});

  @override
  Widget build(BuildContext context) {
    print("image path: ${actionCardModel.icon}");
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, RouteNames.emptyDataWidget);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          children: [
            CustomImage(path: actionCardModel.icon, height: 24.0),
            Utils.horizontalSpace(8.0),
            Expanded(
              child: CustomText(
                text: actionCardModel.title,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
                color: tTextColor,
                maxLine: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
