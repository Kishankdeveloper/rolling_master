import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/core/routes/app_pages.dart';
import 'package:rollingstock/features/asset_master/models/asset_list_model.dart';
import 'package:rollingstock/features/asset_master/models/asset_model.dart';
import '../../../common_function/custom_snackbar.dart';
import '../../../common_function/user_info.dart';
import '../../../service/master_services.dart';

class AssetMasterController extends GetxController {

  var isLoading = false.obs;
  final UserInfo userInfo = Get.find();

  RxList<AssetListModel> assetList = <AssetListModel>[].obs;
  RxList<AssetListModel> allAssetList = <AssetListModel>[].obs;
  AssetModel? assetModel ;
  final services = Get.put(MasterServices());
  final RxString searchQuery = ''.obs;
  final hoveredIndex = (-1).obs;


  @override
  void onInit() {
    fetchMasterData();
    super.onInit();
  }
  void fetchMasterData() async {
    isLoading.value = true;
    try {
      final data = await services.fetchAssetMaster();
      assetList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load asset List");
    } finally {
      isLoading.value = false;
    }
  }

  List<AssetListModel> get filteredAssets {
    if (searchQuery.value.isEmpty) return assetList;
    return assetList.where((asset) {
      final assetNo = asset.assetNo?.toLowerCase() ?? '';
      return assetNo.contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  Future<AssetModel?> fetchMasterDataById(String assetId) async {
    isLoading.value = true;
    try {
      final List<AssetModel> data = await services.fetchAssetDetail(assetNo: assetId);

      if (data.isNotEmpty) {
        assetModel = data.first;
        update();

        // Navigate only if you need to open detail view immediately
        Get.toNamed(
          Routes.ASSET_DETAIL_VIEW,
          arguments: {"model": assetModel},
        );

        return assetModel; // ✅ Return the fetched model for further use
      } else {
        Get.snackbar("No Data", "No asset found for this Asset No.");
        return null;
      }
    } catch (e, stack) {
      print('Error occurred in asset detail API ===> $e');
      print(stack);
      Get.snackbar("Error", "Failed to load Asset List");
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  void saveAssetMasterDetail(Map<String, dynamic> data) async {
    try {
      final response = await services.saveAssetMaster(input: data);
      Get.back();
      if (response == 200) {
        showCustomSnackbar("Coach saved/updated successfully.");
        await Future.delayed(Duration(seconds: 1));
        fetchMasterData();
        Get.back();
      } else {
        showCustomSnackbar("Internal server error");
      }
      // if (response.isNotEmpty) {
      //   int id = response['id'];
      //   EmuCoachMaster newCoach = EmuCoachMaster(
      //     coachId: id,
      //     coachNo: data['coachNo'] ?? '',
      //     owningRly: data['owningRly'],
      //     coachType: data['coachType'],
      //     coachKind: data['coachKind'],
      //     coachCategory: data['coachCategory'],
      //     powerGenerationType: data['powerGenerationType'],

      //     unitNo: data['unitNo'],
      //     localCoachNo: data['localCoachNo'],
      //     manufacturer: data['manufacturer'],
      //     maintType: data['maintType'],
      //     owningShed: data['owningShed'],
      //   );

      //   final index = coachList.indexWhere(
      //     (c) => c.coachNo == newCoach.coachNo,
      //   );
      //   if (index != -1) {
      //     coachList[index] = newCoach;
      //   } else {
      //     coachList.add(newCoach);
      //   }

      //   refreshPlutoGrid();
      //   showCustomSnackbar("Coach saved/updated successfully.");
      //   await Future.delayed(Duration(seconds: 1));
      //   Get.back();
      // } else {
      //   showCustomSnackbar(
      //     "Error: Failed to save/update coach.",
      //     bgColor: Colors.red,
      //   );
      // }
    } catch (e) {
      print("error is --------> ${e.toString()}");
      showCustomSnackbar(
        "Error: Failed to process coach data",
        bgColor: Colors.red,
      );
    }
  }

  void onAssetCardTap(String assetId) async {
    // call here asset details api here...
    await fetchMasterDataById(assetId);
  }

}