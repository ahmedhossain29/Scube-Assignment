import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/presentation/screen/scm_screen/components/circularProgressCard.dart';
import 'package:scube/presentation/screen/scm_screen/components/dataCostInfoCard.dart';
import 'package:scube/presentation/screen/scm_screen/components/dateToggleButtonWidget.dart';
import 'package:scube/presentation/screen/scm_screen/components/energyChartCard.dart';
import 'package:scube/presentation/screen/scm_screen/components/revinew_view_widget.dart';
import 'package:scube/presentation/screen/scm_screen/components/viewToggleButton.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/k_images.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';

class DataViewDetailsScreen extends StatefulWidget {
  const DataViewDetailsScreen({super.key});

  @override
  State<DataViewDetailsScreen> createState() => _DataViewDetailsScreenState();
}

class _DataViewDetailsScreenState extends State<DataViewDetailsScreen> {
  bool isDataView = true;
  bool isTodayData = true;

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
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 40.0,
            left: 0,
            right: 0,
            bottom: 0,
            child:
                isDataView
                    ? Container(
                      decoration: BoxDecoration(
                        color: whiteColor,
                        border: Border.all(color: borderColor, width: 1),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.0),
                          topRight: Radius.circular(24.0),
                        ),
                      ),
                      child: Padding(
                        padding: Utils.symmetric(h: 20.0),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Utils.verticalSpace(40.0),

                              CircularProgressCard(
                                value: 55.00,
                                maxValue: 100,
                                unit: 'kWh/Sqft',
                              ),

                              Utils.verticalSpace(30.0),
                              DateToggleButton(
                                isTodayData: isTodayData,
                                onToggle: (value) {
                                  setState(() {
                                    isTodayData = value;
                                  });
                                },
                              ),

                              Utils.verticalSpace(16.0),
                              if (isTodayData)
                                EnergyChartCard(
                                  title: 'Energy Chart',
                                  totalValue: '5.53 kw',
                                  dataList: todayEnergyData,
                                ),

                              if (!isTodayData) ...[
                                DateRangeSearchBar(),
                                Utils.verticalSpace(10.0),
                                EnergyChartCard(
                                  title: 'Energy Chart',
                                  totalValue: '20.05 kw',
                                  dataList: customDateEnergyData,
                                ),
                                Utils.verticalSpace(16.0),
                                EnergyChartCard(
                                  title: 'Energy Chart',
                                  totalValue: '5.53 kw',
                                  dataList: todayEnergyData,
                                ),
                              ],

                              Utils.verticalSpace(24),
                            ],
                          ),
                        ),
                      ),
                    )
                    : Container(
                      decoration: BoxDecoration(
                        color: whiteColor,
                        border: Border.all(color: borderColor, width: 1),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.0),
                          topRight: Radius.circular(24.0),
                        ),
                      ),
                      child: Padding(
                        padding: Utils.symmetric(h: 20.0),
                        child: Column(
                          children: [
                            Utils.verticalSpace(40.0),
                            CircularProgressCard(
                              value: 45643,
                              maxValue: 100000,
                              unit: 'tk',
                            ),
                            Utils.verticalSpace(30.0),
                            DataCostInfoCard(dataList: sampleDataCostList1),
                          ],
                        ),
                      ),
                    ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: Utils.symmetric(h: 16.0, v: 16.0),
              child: ViewToggleButton(
                isDataView: isDataView,
                onToggle: (value) {
                  setState(() {
                    isDataView = value;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DateRangeSearchBar extends StatefulWidget {
  const DateRangeSearchBar({super.key});

  @override
  State<DateRangeSearchBar> createState() => _DateRangeSearchBarState();
}

class _DateRangeSearchBarState extends State<DateRangeSearchBar> {
  DateTime? fromDate;
  DateTime? toDate;

  Future<void> _pickDate({required bool isFrom}) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        if (isFrom) {
          fromDate = pickedDate;
        } else {
          toDate = pickedDate;
        }
      });
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// From Date
        Expanded(
          child: GestureDetector(
            onTap: () => _pickDate(isFrom: true),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: borderColor, width: 1.5),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    fromDate == null ? 'From Date' : _formatDate(fromDate),
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          fromDate == null
                              ? const Color(0xFF6B7280)
                              : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  CustomImage(path: KImages.calenderIcon, height: 18.0),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        /// To Date
        Expanded(
          child: GestureDetector(
            onTap: () => _pickDate(isFrom: false),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: borderColor, width: 1.5),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    toDate == null ? 'To Date' : _formatDate(toDate),
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          toDate == null
                              ? const Color(0xFF6B7280)
                              : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  CustomImage(path: KImages.calenderIcon, height: 18.0),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        /// Search Button
        GestureDetector(
          onTap: () {
            debugPrint("From: $fromDate | To: $toDate");
          },
          child: Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue, width: 1.5),
            ),
            child: const Icon(Icons.search, color: Colors.blue, size: 26),
          ),
        ),
      ],
    );
  }
}
