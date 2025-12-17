import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:scube/utils/k_images.dart';

class EnergyDataModel {
  final String label;
  final String date;
  final String cost;

  EnergyDataModel({
    required this.label,
    required this.date,
    required this.cost,
  });
}

final List<EnergyDataModel> todayEnergyData = [
  EnergyDataModel(label: 'Data A', date: '2798.50 (20.53%)', cost: '35889 k'),
  EnergyDataModel(
    label: 'Data B',
    date: '7203.50 (30.38%)',
    cost: '50806756 k',
  ),
  EnergyDataModel(label: 'Data C', date: '6596.26 (83.00%)', cost: '5068756 k'),
  EnergyDataModel(label: 'Data D', date: '4596.26 (36.56%)', cost: '3505087 k'),
];

final List<EnergyDataModel> customDateEnergyData = [
  EnergyDataModel(label: 'Data A', date: '2798.50 (20.53%)', cost: '350889 k'),
  EnergyDataModel(label: 'Data D', date: '4596.26 (36.56%)', cost: '3505087 k'),
  EnergyDataModel(label: 'Data E', date: '1596.26 (12.12%)', cost: '1505087 k'),
  EnergyDataModel(
    label: 'Data F',
    date: '8596.26 (66.00%)',
    cost: '75068756 k',
  ),
];

class DataCostModel {
  final String dataLabel;
  final String dataValue;
  final String costLabel;
  final String costValue;

  DataCostModel({
    required this.dataLabel,
    required this.dataValue,
    required this.costLabel,
    required this.costValue,
  });
}

// Dummy Data
final List<DataCostModel> sampleDataCostList1 = [
  DataCostModel(
    dataLabel: 'Data 1',
    dataValue: '2798.50 (29.53%)',
    costLabel: 'Cost 1',
    costValue: '35689 ৳',
  ),
  DataCostModel(
    dataLabel: 'Data 2',
    dataValue: '2798.50 (29.53%)',
    costLabel: 'Cost 2',
    costValue: '35689 ৳',
  ),
  DataCostModel(
    dataLabel: 'Data 3',
    dataValue: '2798.50 (29.53%)',
    costLabel: 'Cost 3',
    costValue: '35689 ৳',
  ),
  DataCostModel(
    dataLabel: 'Data 4',
    dataValue: '2798.50 (29.53%)',
    costLabel: 'Cost 4',
    costValue: '35689 ৳',
  ),
];

// DataView Model Class
class DataViewModel {
  final String icon;
  final String title;
  final bool isActive;
  final String data1Value;
  final String data2Value;

  DataViewModel({
    required this.icon,
    required this.title,
    required this.isActive,
    required this.data1Value,
    required this.data2Value,
  });

  // Helper getter for subtitle
  String get subtitle => isActive ? '(Active)' : '(Inactive)';

  // Helper getter for subtitle color
  Color get subtitleColor => isActive ? Color(0xFF0096FC) : Colors.red;
}

// Dummy Data Lists
final List<DataViewModel> dataViewList = [
  DataViewModel(
    icon: KImages.dataImage,
    title: 'Data View',
    isActive: true,
    data1Value: '555055.63',
    data2Value: '588056.63',
  ),
  DataViewModel(
    icon: KImages.powerImage,
    title: 'Data Type 2',
    isActive: true,
    data1Value: '555055.63',
    data2Value: '588056.63',
  ),
  DataViewModel(
    icon: KImages.solarImage,

    title: 'Data Type 3',
    isActive: false,
    data1Value: '555055.63',
    data2Value: '588056.63',
  ),
  DataViewModel(
    icon: KImages.dataImage,
    title: 'Data Type 4',
    isActive: true,
    data1Value: '555055.63',
    data2Value: '588056.63',
  ),
];

//Action Card
class ActionCardModel {
  final String icon;
  final String title;

  ActionCardModel({required this.icon, required this.title});
}

final List<ActionCardModel> actionCardData = [
  ActionCardModel(icon: KImages.analysic, title: "Analysis Pro"),
  ActionCardModel(icon: KImages.generator, title: "G. Generator"),
  ActionCardModel(icon: KImages.plant, title: "Plant Summery"),
  ActionCardModel(icon: KImages.gas, title: "Natural Gas"),
  ActionCardModel(icon: KImages.generator, title: "G. Generator"),
  ActionCardModel(icon: KImages.water, title: "Water Process"),
];
