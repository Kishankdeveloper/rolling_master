import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/views/asset_detail_screen.dart';
import 'package:rollingstock/features/asset_master/views/asset_master_view.dart';
import 'package:rollingstock/features/asset_type_master/views/asset_type_master_view.dart';
import 'package:rollingstock/features/manufacture_master/views/manufacture_master_view.dart';
import '../../features/asset_owner_master/views/asset_owner_master_view.dart';
import '../../features/login_from_cdmm/bindings/login_from_cdmm_binding.dart';
import '../../features/login_from_cdmm/views/login_from_cdmm_view.dart';
import '../../view/session_expires.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.RS_ASSET_MASTER;

  static final routes = [

    GetPage(name: '/session-expired', page: () => SessionOutPage()),

    GetPage(
      name: '/rs-asset-master/:token',
      page: () => LoginFromCdmmView(
        token: Get.parameters['token'] ?? '',
        origin: Routes.ASSET_MASTER),
      binding: LoginFromCdmmBinding(),
    ),

    GetPage(
      name: '/rs-asset-type-master/:token',
      page: () => LoginFromCdmmView(
          token: Get.parameters['token'] ?? '',
          origin: Routes.ASSET_TYPE_MASTER
      ),
      binding: LoginFromCdmmBinding(),
    ),

    GetPage(
      name: '/rs-asset-owner-master/:token',
      page: () => LoginFromCdmmView(
          token: Get.parameters['token'] ?? '',
        origin: Routes.ASSET_OWNER_MASTER,
      ),
      binding: LoginFromCdmmBinding(),
    ),

    GetPage(
      name: '/rs-manufacture-master/:token',
      page: () => LoginFromCdmmView(
        token: Get.parameters['token'] ?? '',
        origin: Routes.MANUFACTURE_MASTER,
      ),
      binding: LoginFromCdmmBinding(),
    ),

    GetPage(
      name: '/assetMaster',
      page: () => AssetMasterView(),
    ),

    GetPage(
      name: '/assetInfo',
      page: () => AssetDetailScreen(),
    ),

    GetPage(
      name: '/assetTypeMaster',
      page: () => AssetTypeMasterView(),
    ),

    GetPage(
      name: '/assetOwnerMaster',
      page: () => AssetOwnerMasterView(),
    ),

    GetPage(
      name: '/manufactureMaster',
      page: () => ManufactureMasterView(),
    ),

    GetPage(
      name: '/',
      page: () => const Scaffold(body: Center(child: Text("Enter Token"))),
    ),

  ];
}