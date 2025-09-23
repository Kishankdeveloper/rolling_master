class AssetOwnerModel {
  int? dk;
  String? ownerCode;
  String? ownerShortName;
  String? ownerFullName;
  String? ownerType;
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

  AssetOwnerModel(
      {this.dk,
        this.ownerCode,
        this.ownerShortName,
        this.ownerFullName,
        this.ownerType,
        this.contactPerson,
        this.contactEmail,
        this.contactPhone,
        this.address,
        this.validFlag,
        this.remarks,
        this.createdAt,
        this.updatedAt,
        this.createdBy,
        this.updatedBy});

  AssetOwnerModel.fromJson(Map<String, dynamic> json) {
    dk = json['dk'];
    ownerCode = json['ownerCode'];
    ownerShortName = json['ownerShortName'];
    ownerFullName = json['ownerFullName'];
    ownerType = json['ownerType'];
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
