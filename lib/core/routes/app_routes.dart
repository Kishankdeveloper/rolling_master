part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const RS_ASSET_MASTER = _Paths.RS_ASSET_MASTER;

  static const RS_ASSET_TYPE_MASTER = _Paths.RS_ASSET_TYPE_MASTER;

  static const RS_ASSET_OWNER_MASTER = _Paths.RS_ASSET_OWNER_MASTER;

  static const RS_MANUFACTURE_MASTER = _Paths.RS_MANUFACTURE_MASTER;

  static const ASSET_MASTER = _Paths.ASSET_MASTER;

  static const ASSET_DETAIL_VIEW = _Paths.ASSET_DETAIL_VIEW;

  static const ASSET_EDIT_PAGE = _Paths.ASSET_EDIT_PAGE;

  static const ASSET_TYPE_MASTER = _Paths.ASSET_TYPE_MASTER;

  static const ASSET_OWNER_MASTER = _Paths.ASSET_OWNER_MASTER;

  static const MANUFACTURE_MASTER = _Paths.MANUFACTURE_MASTER;
}

abstract class _Paths {
  _Paths._();

  static const RS_ASSET_MASTER = '/rs-asset-master';

  static const RS_ASSET_TYPE_MASTER = '/rs-asset-type-master';

  static const RS_ASSET_OWNER_MASTER = '/rs-asset-owner-master';

  static const RS_MANUFACTURE_MASTER = '/rs-manufacture-master';

  static const ASSET_MASTER = '/assetMaster';

  static const ASSET_DETAIL_VIEW = '/assetInfo';

  static const ASSET_EDIT_PAGE = '/assetEditPage';

  static const ASSET_TYPE_MASTER = '/assetTypeMaster';

  static const ASSET_OWNER_MASTER = '/assetOwnerMaster';

  static const MANUFACTURE_MASTER = '/manufactureMaster';
}