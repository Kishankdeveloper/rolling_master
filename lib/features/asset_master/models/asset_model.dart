class AssetModel {
  AssetMaster? assetMaster;

  AssetModel({this.assetMaster});

  AssetModel.fromJson(Map<String, dynamic> json) {
    assetMaster = json['assetMaster'] != null
        ? AssetMaster.fromJson(json['assetMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (assetMaster != null) {
      data['assetMaster'] = assetMaster!.toJson();
    }
    return data;
  }
}

class AssetMaster {
  int? dk;
  String? assetNo;
  AssetType? assetType;
  Owner? owner;
  String? depot;
  String? manufacturer;
  DateTime? builtDate;
  DateTime? commissionedDate;
  DateTime? condemnedDate;
  String? operationalStatus;
  bool? validFlag;
  String? remarks;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? createdBy;
  String? updatedBy;

  AssetMaster({
    this.dk,
    this.assetNo,
    this.assetType,
    this.owner,
    this.depot,
    this.manufacturer,
    this.builtDate,
    this.commissionedDate,
    this.condemnedDate,
    this.operationalStatus,
    this.validFlag,
    this.remarks,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
  });

  AssetMaster.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic val) =>
        val == null ? null : DateTime.tryParse(val.toString());

    dk = json['dk'];
    assetNo = json['assetNo'];
    assetType =
    json['assetType'] != null ? AssetType.fromJson(json['assetType']) : null;
    owner = json['owner'] != null ? Owner.fromJson(json['owner']) : null;
    depot = json['depot'];
    manufacturer = json['manufacturer'];
    builtDate = parseDate(json['builtDate']);
    commissionedDate = parseDate(json['commissionedDate']);
    condemnedDate = parseDate(json['condemnedDate']);
    operationalStatus = json['operationalStatus'];
    validFlag = json['validFlag'];
    remarks = json['remarks'];
    createdAt = parseDate(json['createdAt']); // ✅ Fixed
    updatedAt = parseDate(json['updatedAt']); // ✅ Fixed
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    String? formatDateOnly(DateTime? dt) =>
        dt != null ? dt.toIso8601String().split('T').first : null;

    data['dk'] = dk;
    data['assetNo'] = assetNo;
    if (assetType != null) data['assetType'] = assetType!.toJson();
    if (owner != null) data['owner'] = owner!.toJson();
    data['depot'] = depot;
    data['manufacturer'] = manufacturer;
    data['builtDate'] = formatDateOnly(builtDate);
    data['commissionedDate'] = formatDateOnly(commissionedDate);
    data['condemnedDate'] = formatDateOnly(condemnedDate);
    data['operationalStatus'] = operationalStatus;
    data['validFlag'] = validFlag;
    data['remarks'] = remarks;
    data['createdAt'] = formatDateOnly(createdAt);
    data['updatedAt'] = formatDateOnly(updatedAt);
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    return data;
  }
}

class AssetType {
  int? dk;
  String? assetCategory;
  String? assetType;
  String? designType;
  String? assetSubType;
  String? traction;
  String? gaugeType;
  int? codalLifeMonths;
  String? remarks;
  bool? validFlag;
  String? createdAt;
  String? updatedAt;
  String? createdBy;
  String? updatedBy;

  AssetType({
    this.dk,
    this.assetCategory,
    this.assetType,
    this.designType,
    this.assetSubType,
    this.traction,
    this.gaugeType,
    this.codalLifeMonths,
    this.remarks,
    this.validFlag,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
  });

  AssetType.fromJson(Map<String, dynamic> json) {
    dk = json['dk'];
    assetCategory = json['assetCategory'];
    assetType = json['assetType'];
    designType = json['designType'];
    assetSubType = json['assetSubType'];
    traction = json['traction'];
    gaugeType = json['gaugeType'];
    codalLifeMonths = json['codalLifeMonths'];
    remarks = json['remarks'];
    validFlag = json['validFlag'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['dk'] = dk;
    data['assetCategory'] = assetCategory;
    data['assetType'] = assetType;
    data['designType'] = designType;
    data['assetSubType'] = assetSubType;
    data['traction'] = traction;
    data['gaugeType'] = gaugeType;
    data['codalLifeMonths'] = codalLifeMonths;
    data['remarks'] = remarks;
    data['validFlag'] = validFlag;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    return data;
  }
}

class Owner {
  int? dk;
  String? ownerCode;
  String? ownerShortName;
  String? ownerFullName;
  String? ownerType;
  AssetType? assetType;
  String? contactPerson;
  String? contactEmail;
  String? contactPhone;
  String? address;
  bool? validFlag;
  String? remarks;
  String? createdAt;
  String? updatedAt;
  String? createdBy;
  String? updatedBy;

  Owner({
    this.dk,
    this.ownerCode,
    this.ownerShortName,
    this.ownerFullName,
    this.ownerType,
    this.assetType,
    this.contactPerson,
    this.contactEmail,
    this.contactPhone,
    this.address,
    this.validFlag,
    this.remarks,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
  });

  Owner.fromJson(Map<String, dynamic> json) {
    dk = json['dk'];
    ownerCode = json['ownerCode'];
    ownerShortName = json['ownerShortName'];
    ownerFullName = json['ownerFullName'];
    ownerType = json['ownerType'];
    assetType =
    json['assetType'] != null ? AssetType.fromJson(json['assetType']) : null;
    contactPerson = json['contactPerson'];
    contactEmail = json['contactEmail'];
    contactPhone = json['contactPhone'];
    address = json['address'];
    validFlag = json['validFlag'];
    remarks = json['remarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['dk'] = dk;
    data['ownerCode'] = ownerCode;
    data['ownerShortName'] = ownerShortName;
    data['ownerFullName'] = ownerFullName;
    data['ownerType'] = ownerType;
    if (assetType != null) data['assetType'] = assetType!.toJson();
    data['contactPerson'] = contactPerson;
    data['contactEmail'] = contactEmail;
    data['contactPhone'] = contactPhone;
    data['address'] = address;
    data['validFlag'] = validFlag;
    data['remarks'] = remarks;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    return data;
  }
}
