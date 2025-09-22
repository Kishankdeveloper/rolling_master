import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/core/routes/app_pages.dart';
import 'package:rollingstock/features/asset_type_master/models/asset_type_list_model.dart';

import '../../../common_function/custom_snackbar.dart';
import '../../../common_function/user_info.dart';
import '../../../service/master_services.dart';
import '../../asset_master/models/asset_model.dart';

class AssetTypeMasterController extends GetxController {

  var isLoading = false.obs;
  final UserInfo userInfo = Get.find();

  RxList<AssetTypeListModel> assetList = <AssetTypeListModel>[].obs;
  RxList<AssetTypeListModel> allAssetList = <AssetTypeListModel>[].obs;
  final services = Get.put(MasterServices());
  final RxString searchQuery = ''.obs;

  AssetModel? assetModel ;
  final hoveredIndex = (-1).obs;


  @override
  void onInit() {
    fetchMasterData();
    super.onInit();
  }

  void fetchMasterData() async {
    isLoading.value = true;
    try {
      final data = await services.fetchAssetTypeMaster();
      assetList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load asset List");
    } finally {
      isLoading.value = false;
    }
  }

  List<AssetTypeListModel> get filteredAssets {
    if (searchQuery.value.isEmpty) return assetList;
    return assetList.where((asset) {
      final assetNo = asset.assetType?.toLowerCase() ?? '';
      return assetNo.contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void saveAssetTypeMasterDetail(Map<String, dynamic> data) async {
    try {
      final response = await services.saveAssetTypeMaster(input: data);
      Get.back();
      if (response == 200) {
        showCustomSnackbar("Asset saved/updated successfully.");
        await Future.delayed(Duration(seconds: 1));
        Get.offAndToNamed(Routes.ASSET_MASTER);
      } else {
        showCustomSnackbar("Internal server error");
      }
    } catch (e) {
      showCustomSnackbar(
        "Error: Failed to process asset data",
        bgColor: Colors.red,
      );
    }
  }

 // void onAssetCardTap(String assetId) async {
    // call here asset details api here...
 //   await fetchMasterDataById(assetId);
 // }
}