import 'package:flutter/material.dart';
import 'package:rollingstock/features/asset_owner_master/controllers/asset_owner_master.dart';
import 'package:get/get.dart';

import '../../../common_function/widgets/dropdown.dart';
import '../../../common_function/widgets/text.dart';
import '../../../common_function/widgets/text_static.dart';

class AssetOwnerEditPage extends StatefulWidget {
  const AssetOwnerEditPage({super.key});

  @override
  State<AssetOwnerEditPage> createState() => _AssetOwnerEditPageState();
}

class _AssetOwnerEditPageState extends State<AssetOwnerEditPage> {

  final formKey = GlobalKey<FormState>();
  final AssetOwnerMasterController controllers = Get.put(AssetOwnerMasterController());

  final assetOwnerID = TextEditingController();
  final ownerCodeController = TextEditingController();
  final ownerFullNameController = TextEditingController();
  final ownerShortNameController = TextEditingController();
  final ownerTypeController = TextEditingController();
  final contactPersonController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactPhoneController = TextEditingController();
  final addressController = TextEditingController();
  final remarkController = TextEditingController();
  final createdByController = TextEditingController();
  final validFlag = TextEditingController();


  bool _isSubmitting = false;

  void setValue() {
    if (controllers.assetOwnerModel?.dk != null) {
      assetOwnerID.text = controllers.assetOwnerModel?.dk.toString() ?? "";
    }

    if (controllers.assetOwnerModel?.ownerCode != null) {
      ownerCodeController.text = controllers.assetOwnerModel?.ownerCode  ?? '';
    }

    if (controllers.assetOwnerModel?.ownerShortName != null) {
      ownerShortNameController.text = controllers.assetOwnerModel?.ownerShortName  ?? '';
    }

    if (controllers.assetOwnerModel?.ownerFullName != null) {
      ownerFullNameController.text = controllers.assetOwnerModel?.ownerFullName  ?? '';
    }

    if (controllers.assetOwnerModel?.ownerType != null) {
      ownerTypeController.text = controllers.assetOwnerModel?.ownerType  ?? '';
    }

    if (controllers.assetOwnerModel?.contactPerson != null) {
      contactPersonController.text = controllers.assetOwnerModel?.contactPerson  ?? '';
    }

    if (controllers.assetOwnerModel?.contactPhone != null) {
      contactPhoneController.text = controllers.assetOwnerModel?.contactPhone  ?? '';
    }

    if (controllers.assetOwnerModel?.contactEmail != null) {
      contactEmailController.text = controllers.assetOwnerModel?.contactEmail  ?? '';
    }

    if (controllers.assetOwnerModel?.address != null) {
      addressController.text = controllers.assetOwnerModel?.address  ?? '';
    }

    if (controllers.assetOwnerModel?.validFlag != null) {
      validFlag.text = '${controllers.assetOwnerModel?.validFlag}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final AssetOwnerMasterController controller = Get.find<AssetOwnerMasterController>();
    setValue();
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.15,
        vertical: 40,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double maxWidth = constraints.maxWidth;
                const double spacing = 16.0;
                final int crossAxisCount = maxWidth >= 1100
                    ? 3
                    : maxWidth >= 700
                    ? 2
                    : 1;

                final double totalSpacing = (crossAxisCount - 1) * spacing;
                final double itemWidth = (maxWidth - totalSpacing) / crossAxisCount;

                final double childAspectRatio = 320 / 72;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Add/Update Asset Owner Details",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),

                    GridView.count(
                      crossAxisCount: crossAxisCount,
                      shrinkWrap: true,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: childAspectRatio,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        CustomTextField(
                          label: "Owner Code",
                          controller: ownerCodeController,
                          isRequired: true,
                          maxLength: 15,
                          width: itemWidth,
                        ),

                        CustomTextField(
                          label: "Owner Short Name",
                          controller: ownerShortNameController,
                          isRequired: true,
                          maxLength: 15,
                          width: itemWidth,
                        ),

                        CustomTextField(
                          label: "Owner Full Name",
                          controller: ownerFullNameController,
                          isRequired: true,
                          maxLength: 30,
                          width: itemWidth,
                        ),

                        CustomDropdownField(
                          label: "Owner Type",
                          isRequired: true,
                          value: ownerTypeController.text.isEmpty ? null : ownerTypeController.text,
                          onChanged: (v) =>
                          ownerTypeController.text = (v)!,
                          hintText: "Select",
                          items:  ["RLY", "DEPOT", "ZONE", "DIVISION"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomTextField(
                          label: "Contact Person",
                          controller: contactPersonController,
                          isRequired: true,
                          maxLength: 20,
                          width: itemWidth,
                        ),

                        CustomTextField(
                          label: "Contact Email",
                          controller: contactEmailController,
                          isRequired: true,
                          maxLength: 50,
                          width: itemWidth,
                        ),

                        CustomTextField(
                          label: "Contact Phone",
                          controller: contactPhoneController,
                          isRequired: false,
                          maxLength: 15,
                          width: itemWidth),

                        CustomStaticField(
                          label: "Address",
                          value: addressController.text,
                          isRequired: false,
                          width: itemWidth,
                        ),

                        CustomTextField(
                          label: "Remarks",
                          controller: remarkController,
                          isRequired: true,
                          maxLength: 15,
                          width: itemWidth,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton(
                          onPressed: () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: const Text("Cancel"),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _isSubmitting
                              ? null
                              : () {
                            if (formKey.currentState!.validate()) {
                              setState(() => _isSubmitting = true);
                              final data = {
                                  {
                                    "dk": assetOwnerID.text,
                                    "ownerCode": ownerCodeController.text,
                                    "ownerShortName": ownerShortNameController.text,
                                    "ownerFullName": ownerFullNameController.text,
                                    "ownerType": ownerTypeController.text,
                                    "contactPerson": contactPersonController.text,
                                    "contactEmail": contactEmailController.text,
                                    "contactPhone": contactPhoneController.text,
                                    "address": addressController.text,
                                //    "validFlag": validFlag.text,
                                    "remarks": remarkController.text,
                                  }
                              };
                              // TODO: collect data & submit
                              Get.dialog(
                                Center(child: CircularProgressIndicator()),
                                barrierDismissible: false,
                              );
                              final finalData = data.first.map((key, value) {
                                return MapEntry(key, value == "" ? null : value);
                              });

                              controller.saveAssetOwnerMasterDetail(finalData);

                              setState(() {
                                _isSubmitting = false;
                              });
                              setState(() => _isSubmitting = false);
                            } else {
                              // optional: show validation errors
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("Save"),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  String convertSpacesToUnderscores(String input) {
    return input.replaceAll(' ', '_');
  }
}
