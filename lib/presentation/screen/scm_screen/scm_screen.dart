import 'package:flutter/material.dart';
import 'package:scube/data/dummyData/dummy_data_model.dart';
import 'package:scube/presentation/screen/scm_screen/components/dataViewCard.dart';
import 'package:scube/presentation/screen/scm_screen/components/electricityCard.dart';
import 'package:scube/presentation/screen/scm_screen/components/quickActionCard.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_text.dart';

class SCMDashboardScreen extends StatefulWidget {
  const SCMDashboardScreen({super.key});

  @override
  State<SCMDashboardScreen> createState() => _SCMDashboardScreenState();
}

class _SCMDashboardScreenState extends State<SCMDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  bool isSourceView = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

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
        padding: Utils.symmetric(h: 20.0, v: 16.0),
        child: Column(
          children: [
            // Main Container with Tab + Electricity + Data Views
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: Column(
                  children: [
                    // Tab Bar
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: borderColor, width: 1),
                        ),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.grey.shade600,
                        indicator: BoxDecoration(
                          color: Color(0xFF2196F3),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.0),
                            topRight: Radius.circular(10.0),
                          ),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelStyle: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                        ),
                        unselectedLabelStyle: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                        ),
                        tabs: [
                          Tab(text: 'Summary'),
                          Tab(text: 'SLD'),
                          Tab(text: 'Data'),
                        ],
                      ),
                    ),

                    // Content
                    Expanded(
                      child: Column(
                        children: [
                          // Electricity Card - Fixed
                          Padding(
                            padding: Utils.symmetric(h: 16.0, v: 8.0),
                            child: ElectricityCard(
                              totalPower: '5.53 kw',
                              isSourceView: isSourceView,
                              onToggle: (value) {
                                setState(() {
                                  isSourceView = value;
                                });
                              },
                            ),
                          ),
                          Padding(
                            padding: Utils.symmetric(h: 16.0),
                            child: Container(height: 2, color: borderColor),
                          ),
                          Utils.verticalSpace(10.0),

                          // Data Views List with Scrollbar - Scrollable
                          Expanded(
                            child: Padding(
                              padding: Utils.symmetric(h: 16.0),
                              child: Scrollbar(
                                controller: _scrollController,
                                thumbVisibility: true,
                                thickness: 6.0,
                                radius: Radius.circular(10),
                                child: ListView.builder(
                                  controller: _scrollController,
                                  padding: EdgeInsets.only(bottom: 16.0),
                                  itemCount: dataViewList.length,
                                  itemBuilder: (context, index) {
                                    final data = dataViewList[index];
                                    return Padding(
                                      padding: Utils.only(bottom: 10.0),
                                      child: DataViewCard(dataView: data),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Utils.verticalSpace(16.0),

            // Quick Action Grid - Expanded
            Expanded(
              flex: 1,
              child: GridView.builder(
                itemCount: actionCardData.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12.0,
                  crossAxisSpacing: 12.0,
                  childAspectRatio: 3.5,
                ),
                itemBuilder: (context, index) {
                  final data = actionCardData[index];
                  return QuickActionCard(actionCardModel: data);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
