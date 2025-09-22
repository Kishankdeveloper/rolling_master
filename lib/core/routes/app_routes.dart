part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const RS_ASSET_MASTER = _Paths.RS_ASSET_MASTER;

  static const ASSET_MASTER = _Paths.ASSET_MASTER;

  static const ASSET_DETAIL_VIEW = _Paths.ASSET_DETAIL_VIEW;

  static const ASSET_EDIT_PAGE = _Paths.ASSET_EDIT_PAGE;

  static const ASSET_TYPE_MASTER = _Paths.ASSET_TYPE_MASTER;
}

abstract class _Paths {
  _Paths._();

  static const RS_ASSET_MASTER = '/rs-asset-master';

  static const ASSET_MASTER = '/assetMaster';

  static const ASSET_DETAIL_VIEW = '/assetInfo';

  static const ASSET_EDIT_PAGE = '/assetEditPage';

  static const ASSET_TYPE_MASTER = '/assetTypeMaster';
}