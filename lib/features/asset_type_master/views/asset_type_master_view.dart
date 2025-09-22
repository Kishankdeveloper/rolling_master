import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/common_function/widgets/header.dart';
import 'asset_type_card_grid.dart';

class AssetTypeMasterView extends StatelessWidget {
  final AssetTypeMasterViewController controller = Get.put(AssetTypeMasterViewController());
  AssetTypeMasterView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(
              context,
              'Asset Type Master',
              Icons.car_repair_outlined,
              false,
              false,
              null,
              null,
              null
          ),
          Expanded(child: AssetTypeCardGrid())
        ],
      ),
    );
  }
}

class AssetTypeMasterViewController {
}
