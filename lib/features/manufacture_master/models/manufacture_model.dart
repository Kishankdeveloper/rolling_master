class ManufactureModel {
  int? manufacturerId;
  String? manufacturerShortName;
  String? manufacturerFullName;
  String? assetCategory;
  String? country;
  bool? validFlag;
  String? createdAt;
  String? updatedAt;
  String? createdBy;
  String? updatedBy;

  ManufactureModel(
      {this.manufacturerId,
        this.manufacturerShortName,
        this.manufacturerFullName,
        this.assetCategory,
        this.country,
        this.validFlag,
        this.createdAt,
        this.updatedAt,
        this.createdBy,
        this.updatedBy});

  ManufactureModel.fromJson(Map<String, dynamic> json) {
    manufacturerId = json['manufacturerId'];
    manufacturerShortName = json['manufacturerShortName'];
    manufacturerFullName = json['manufacturerFullName'];
    assetCategory = json['assetCategory'];
    country = json['country'];
    validFlag = json['validFlag'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['manufacturerId'] = manufacturerId;
    data['manufacturerShortName'] = manufacturerShortName;
    data['manufacturerFullName'] = manufacturerFullName;
    data['assetCategory'] = assetCategory;
    data['country'] = country;
    data['validFlag'] = validFlag;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    return data;
  }
}
