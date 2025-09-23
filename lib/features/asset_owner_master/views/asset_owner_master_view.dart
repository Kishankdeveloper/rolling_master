import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/common_function/widgets/header.dart';
import 'package:rollingstock/features/asset_master/controllers/asset_master_controller.dart';
import 'package:rollingstock/features/asset_master/views/asset_card_grid.dart';
import 'package:rollingstock/features/asset_owner_master/controllers/asset_owner_master.dart';
import 'package:rollingstock/features/asset_owner_master/views/asset_owner_grid.dart';

class AssetOwnerMasterView extends StatelessWidget {
  final AssetOwnerMasterController controller = Get.put(AssetOwnerMasterController());
  AssetOwnerMasterView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(
              context,
              'Asset Owner Master',
              Icons.car_repair_outlined,
              false,
              false,
              null,
              null,
              null
          ),
          Expanded(child: AssetOwnerCardGrid())
        ],
      ),
    );
  }
}
