class AssetTypeListModel {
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

  AssetTypeListModel(
      {this.dk,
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
        this.updatedBy});

  AssetTypeListModel.fromJson(Map<String, dynamic> json) {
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
