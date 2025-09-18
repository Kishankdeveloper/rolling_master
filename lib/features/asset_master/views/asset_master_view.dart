import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/common_function/widgets/header.dart';
import 'package:rollingstock/features/asset_master/controllers/asset_master_controller.dart';
import 'package:rollingstock/features/asset_master/views/asset_card_grid.dart';

class AssetMasterView extends StatelessWidget {
  final AssetMasterController controller = Get.put(AssetMasterController());
  AssetMasterView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(
              context,
              'Asset Master',
              Icons.car_repair_outlined,
              false,
              false,
              null,
              null,
              null
          ),
          Expanded(child: AssetCardGrid())
        ],
      ),
    );
  }
}
