import 'package:flutter/material.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/k_images.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';

class EmptyDataWidget extends StatelessWidget {
  const EmptyDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9E4F1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: blackColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: CustomText(
          text: 'SCM',
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
          color: blackColor,
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_outlined, color: blackColor),
                onPressed: () {},
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: Utils.symmetric(h: 24.0, v: 16.0),
        child: Container(
          decoration: BoxDecoration(
            color: whiteColor,
            border: Border.all(color: borderColor, width: 1),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: CustomImage(
                  path: KImages.emptyImage,
                  fit: BoxFit.cover,
                  width: 260.0,
                  height: 190.0,
                ),
              ),
              Utils.verticalSpace(12.0),
              CustomText(
                text: 'No data is here, \nplease wait.',
                fontSize: 14.0,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
