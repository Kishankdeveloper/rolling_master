import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/models/asset_list_model.dart';
import 'package:rollingstock/features/asset_master/models/asset_model.dart';
import 'package:rollingstock/features/asset_owner_master/models/asset_owner_model.dart';
import 'package:rollingstock/features/asset_type_master/models/asset_type_list_model.dart';
import 'package:rollingstock/features/manufacture_master/models/manufacture_model.dart';
import '../features/login_from_cdmm/controllers/api_client.dart';
import '../features/login_from_cdmm/controllers/authenticator.dart';


class MasterServices extends GetConnect {
  final userAuthenticator = Get.find<UserAuthenticator>();
  final api = Get.put(ApiClient());
  final apiFull = Get.put(ApiClientFullUrl());


  Future<List<AssetListModel>> fetchAssetMaster() async {
    try {
      final response = await api.get('asset/list');

      if (response.statusCode == 401) {
        Future.microtask(() {
          if (Get.currentRoute != '/session-expired') {
            Get.offAllNamed('/session-expired');
          }
        });
        throw Exception("Session Expired");
      }

      if (response.statusCode == 200 && response.body is List) {
        final List data = response.body as List;
        return data.map((e) => AssetListModel.fromJson(e)).toList();
      } else if (response.statusCode == 404) {
        return <AssetListModel>[];
      } else {
        throw Exception("Failed to load asset data");
      }
    } catch (e, stackTrace) {
      // Log error for debugging
      print('Error occurred in fetchAssetMaster ===> $e');
      print('StackTrace ===> $stackTrace');

      // Optionally show error to user
      Get.snackbar("Error", "Unable to load asset list. Please try again.");

      // Return an empty list instead of crashing
      return <AssetListModel>[];
    }
  }

  Future<List<AssetModel>> fetchAssetDetail({required String assetNo}) async {
    try {
      final response = await api.get('asset/getAssetDetails?assetNo=$assetNo');

      if (response.statusCode == 401) {
        Future.microtask(() {
          if (Get.currentRoute != '/session-expired') {
            Get.offAllNamed('/session-expired');
          }
        });
        throw Exception("Session Expired");
      }

      if (response.statusCode == 200) {
        // Safely handle Map or List response
        if (response.body is Map<String, dynamic>) {
          return [AssetModel.fromJson(response.body)];
        } else if (response.body is List) {
          return (response.body as List)
              .map((json) => AssetModel.fromJson(json))
              .toList();
        } else {
          throw Exception("Unexpected data format from API");
        }
      }

      if (response.statusCode == 404) {
        return <AssetModel>[];
      }

      throw Exception("Failed to load Asset Data: ${response.statusCode}");
    } catch (e, stack) {
      debugPrint('Error occurred in fetchAssetDetail ===> $e');
      debugPrint('$stack');
      return <AssetModel>[];
    }
  }

  Future<int?> saveAssetMaster({Map? input}) async {
    final response = await api.post('asset/saveOrUpdate', input);
    return response.statusCode;
  }

  Future<List<AssetTypeModel>> fetchAssetTypeMaster() async {
    final response = await api.get('asset-type/list');
    if (response.statusCode == 401) {
      Future.microtask(() {
        if (Get.currentRoute != '/session-expired') {
          Get.offAllNamed('/session-expired');
        }
      });
      throw Exception("Session Expires");
    }

    if (response.statusCode == 200 && response.body is List) {
      final List data = response.body as List;
      return data.map((e) => AssetTypeModel.fromJson(e)).toList();
    } else if (response.statusCode == 404) {
      return <AssetTypeModel>[];
    } else {
      throw Exception("Failed to load asset type Data:");
    }
  }

  Future<List<AssetOwnerModel>> fetchAssetOwnerMaster() async {
    final response = await api.get('asset-owner/list');
    if (response.statusCode == 401) {
      Future.microtask(() {
        if (Get.currentRoute != '/session-expired') {
          Get.offAllNamed('/session-expired');
        }
      });
      throw Exception("Session Expires");
    }

    if (response.statusCode == 200 && response.body is List) {
      final List data = response.body as List;
      return data.map((e) => AssetOwnerModel.fromJson(e)).toList();
    } else if (response.statusCode == 404) {
      return <AssetOwnerModel>[];
    } else {
      throw Exception("Failed to load asset type Data:");
    }
  }

  Future<int?> saveAssetTypeMaster({Map? input}) async {
    final response = await api.post('asset-type/saveOrUpdate', input);
    return response.statusCode;
  }

  Future<List<AssetTypeModel>> fetchAssetTypeDetail({required String assetID}) async {
    try {
      final response = await api.get('asset-type/filter?dk=$assetID');

      if (response.statusCode == 401) {
        Future.microtask(() {
          if (Get.currentRoute != '/session-expired') {
            Get.offAllNamed('/session-expired');
          }
        });
        throw Exception("Session Expired");
      }

      if (response.statusCode == 200) {
        if (response.body is Map<String, dynamic>) {
          return [AssetTypeModel.fromJson(response.body)];
        } else if (response.body is List) {
          return (response.body as List)
              .map((json) => AssetTypeModel.fromJson(json))
              .toList();
        } else {
          throw Exception("Unexpected data format from API");
        }
      }

      if (response.statusCode == 404) {
        return <AssetTypeModel>[];
      }

      throw Exception("Failed to load Asset Data: ${response.statusCode}");
    } catch (e, stack) {
      debugPrint('Error occurred in fetchAssetDetail ===> $e');
      debugPrint('$stack');
      return <AssetTypeModel>[];
    }
  }

  Future<int?> saveAssetOwnerMaster({Map? input}) async {
    final response = await api.post('asset-owner/saveOrUpdate', input);
    return response.statusCode;
  }

  Future<List<ManufactureModel>> fetchManufactureMaster() async {
    final response = await api.get('manufacturer/list');
    if (response.statusCode == 401) {
      Future.microtask(() {
        if (Get.currentRoute != '/session-expired') {
          Get.offAllNamed('/session-expired');
        }
      });
      throw Exception("Session Expires");
    }

    if (response.statusCode == 200 && response.body is List) {
      final List data = response.body as List;
      return data.map((e) => ManufactureModel.fromJson(e)).toList();
    } else if (response.statusCode == 404) {
      return <ManufactureModel>[];
    } else {
      throw Exception("Failed to load manufacture Data:");
    }
  }

  Future<List<ManufactureModel>> fetchManufactureDetail({required String manufactureId}) async {
    final response = await api.get('manufacturer/filter?manufacturerId=$manufactureId');
    if (response.statusCode == 401) {
      Future.microtask(() {
        if (Get.currentRoute != '/session-expired') {
          Get.offAllNamed('/session-expired');
        }
      });
      throw Exception("Session Expires");
    }

    if (response.statusCode == 200 && response.body is List) {
      final List data = response.body as List;
      return data.map((e) => ManufactureModel.fromJson(e)).toList();
    } else if (response.statusCode == 404) {
      return <ManufactureModel>[];
    } else {
      throw Exception("Failed to load asset type Data:");
    }
  }

  Future<int?> saveManufactureMaster({Map? input}) async {
    final response = await api.post('manufacturer/saveOrUpdate', input);
    return response.statusCode;
  }
}