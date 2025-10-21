import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/manufacture_master/views/manufacturer_grid.dart';
import '../../../common_function/widgets/header.dart';
import '../controllers/manufacture_controller.dart';

class ManufactureMasterView extends StatelessWidget {
  final ManufactureController controller = Get.put(ManufactureController());
  ManufactureMasterView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(
            context,
            'Manufacturer',
            false,
            false,
            null,
            null,
            false,
            null,
          ),
          Expanded(child: ManufacturerGrid())
        ],
      ),
    );
  }
}
