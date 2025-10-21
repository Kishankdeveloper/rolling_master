import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/login_from_cdmm/controllers/token.dart';
import '../../../core/routes/app_pages.dart';
import 'authenticator.dart';

class LoginFromCdmmController extends GetxController {
  UserAuthenticator userAuthenticator = Get.put(
    UserAuthenticator(
      authProvider: Get.find(),
      localStorageProvider: Get.find(),
      jwtHelper: Get.find(),
    ),
  );

  var token = '';
  final count = 0.obs;
  var origin = '';
  @override
  void onInit() {
    EasyLoading.show(status: 'Loading Dashboard...');
    var uriArr = Uri.base.toString().split('/');
    token = uriArr[uriArr.length - 1];
    checkAuthFormCdmm();
    super.onInit();
  }

  Future<void> checkAuthFormCdmm() async {
    var res = await userAuthenticator.checkAuthenticationForCdmm(
      Token(access_token: token, refresh_token: token),
    );
    res.fold(
          (failure) {
        EasyLoading.dismiss();
        Get.back();
        Get.snackbar(
          "Failed Authentication",
          "Please checked token, failed to Authenticate!",
        );
      },
          (result) {
        EasyLoading.dismiss();
        if (origin == Routes.ASSET_MASTER) {
          Get.offAllNamed(Routes.ASSET_MASTER);
        } else if(origin == Routes.ASSET_TYPE_MASTER) {
          Get.offAllNamed(Routes.ASSET_TYPE_MASTER);
        } else if(origin ==  Routes.ASSET_OWNER_MASTER){
          Get.offAllNamed(Routes.ASSET_OWNER_MASTER);
        } else if(origin == Routes.MANUFACTURE_MASTER) {
          Get.offAllNamed(Routes.MANUFACTURE_MASTER);
        }
      },
    );
  }

  void increment() => count.value++;
}
