import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common_function/custom_snackbar.dart';
import '../../../common_function/user_info.dart';
import '../../../core/routes/app_pages.dart';
import '../../../service/master_services.dart';
import '../models/asset_owner_model.dart';

class AssetOwnerMasterController extends GetxController {
  var isLoading = false.obs;
  final UserInfo userInfo = Get.find();

  RxList<AssetOwnerModel> assetOwnerList = <AssetOwnerModel>[].obs;
  final services = Get.put(MasterServices());
  final RxString searchQuery = ''.obs;

  AssetOwnerModel? assetOwnerModel ;
  final hoveredIndex = (-1).obs;


  @override
  void onInit() {
    fetchMasterData();
    super.onInit();
  }

  void fetchMasterData() async {
    isLoading.value = true;
    try {
      final data = await services.fetchAssetOwnerMaster();
      assetOwnerList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load asset List");
    } finally {
      isLoading.value = false;
    }
  }

  List<AssetOwnerModel> get filteredAssets {
    if (searchQuery.value.isEmpty) return assetOwnerList;
    return assetOwnerList.where((asset) {
      final assetNo = asset.ownerFullName?.toLowerCase() ?? '';
      return assetNo.contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void saveAssetOwnerMasterDetail(Map<String, dynamic> data) async {
    try {
      final response = await services.saveAssetOwnerMaster(input: data);
      Get.back();
      if (response == 200) {
        showCustomSnackbar("Asset Owner details saved/updated successfully.");
        await Future.delayed(Duration(seconds: 1));
        Get.offAndToNamed(Routes.ASSET_MASTER);
      } else {
        showCustomSnackbar("Internal server error");
      }
    } catch (e) {
      print("owner error is ===> ${e.toString()}");
      showCustomSnackbar(
        "Error: Failed to process asset data",
        bgColor: Colors.red,
      );
    }
  }

  void onAssetOwnerCardTap(String assetId) async {
    // call here asset details api here...
    /*await fetchMasterDataById(assetId);*/
  }
}