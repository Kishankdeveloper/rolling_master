import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/views/asset_detail_screen.dart';
import 'package:rollingstock/features/asset_master/views/asset_master_view.dart';
import 'package:rollingstock/features/asset_type_master/views/asset_type_master_view.dart';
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
      page: () => LoginFromCdmmView(token: Get.parameters['token'] ?? ''),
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
      name: '/',
      page: () => const Scaffold(body: Center(child: Text("Enter Token"))),
    ),

  ];
}