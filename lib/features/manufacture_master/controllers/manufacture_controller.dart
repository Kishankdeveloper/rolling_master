import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/manufacture_master/models/manufacture_model.dart';
import 'package:rollingstock/features/manufacture_master/views/manufacture_edit.dart';

import '../../../common_function/custom_snackbar.dart';
import '../../../common_function/user_info.dart';
import '../../../core/routes/app_pages.dart';
import '../../../service/master_services.dart';

class ManufactureController extends GetxController {
  var isLoading = false.obs;
  final UserInfo userInfo = Get.find();
  final RxString searchQuery = ''.obs;
  ManufactureModel? manufactureModel;
  final hoveredIndex = (-1).obs;

  RxList<ManufactureModel> manufactureList = <ManufactureModel>[].obs;

  final services = Get.put(MasterServices());


  @override
  void onInit() {
    fetchMasterData();
    super.onInit();
  }

  void fetchMasterData() async {
    isLoading.value = true;
    try {
      final data = await services.fetchManufactureMaster();
      manufactureList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load manufacture List");
    } finally {
      isLoading.value = false;
    }
  }

  List<ManufactureModel> get filteredManufacture {
    if (searchQuery.value.isEmpty) return manufactureList;
    return manufactureList.where((manufacture) {
      final assetNo = manufacture.manufacturerFullName?.toLowerCase() ?? '';
      return assetNo.contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void saveManufactureMasterDetail(Map<String, dynamic> data) async {
    try {
      final response = await services.saveAssetOwnerMaster(input: data);
      Get.back();
      if (response == 200) {
        showCustomSnackbar("Manufacture details saved/updated successfully.");
        await Future.delayed(Duration(seconds: 1));
        Get.offAndToNamed(Routes.MANUFACTURE_MASTER);
      } else {
        showCustomSnackbar("Internal server error");
      }
    } catch (e) {
      showCustomSnackbar(
        "Error: Failed to process data",
        bgColor: Colors.red,
      );
    }
  }

  void onManufactureCardTap(String manufactureId) async {
    try {
      final data = await services.fetchManufactureDetail(manufactureId: manufactureId);
      manufactureModel = data[0];
      await Get.dialog(ManufactureEdit());
    } catch (e) {
      Get.snackbar("Error", "Failed to get manufacture detail");
    } finally {

    }
  }

}