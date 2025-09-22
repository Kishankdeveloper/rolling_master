import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/models/asset_model.dart';
import '../../../common_function/widgets/text.dart';
import '../controllers/asset_type_master_controller.dart';

class AssetTypeEditPage extends StatefulWidget {
  final AssetModel assetModel;
  const AssetTypeEditPage({super.key, required this.assetModel});

  @override
  State<AssetTypeEditPage> createState() => _AssetTypeEditPageState();
}

class _AssetTypeEditPageState extends State<AssetTypeEditPage> {
  final formKey = GlobalKey<FormState>();
  final AssetTypeMasterController controller = Get.put(AssetTypeMasterController());

  final assetCategoryController = TextEditingController();
  final assetTypeController = TextEditingController();
  final designTypeController = TextEditingController();
  final assetSubTypeController = TextEditingController();
  final tractionController = TextEditingController();
  final gaugeTypeController = TextEditingController();
  final codalLifeMonthsController = TextEditingController();
  final remarkController = TextEditingController();
  final validFlag = TextEditingController();
  final assetID = TextEditingController();

  bool _isSubmitting = false;

  void setValue() {
    // Assign dropdowns (RxnString to non-reactive)

    if (widget.assetModel.assetMaster?.assetType?.dk != null) {
      assetID.text = widget.assetModel.assetMaster?.assetType?.dk.toString()  ?? '';
    }

     if (widget.assetModel.assetMaster?.assetType?.assetType != null) {
        assetTypeController.text = widget.assetModel.assetMaster?.assetType?.assetType  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.assetCategory != null) {
      assetCategoryController.text = widget.assetModel.assetMaster?.assetType?.assetCategory  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.assetSubType != null) {
      assetSubTypeController.text = widget.assetModel.assetMaster?.assetType?.assetSubType  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.designType != null) {
      designTypeController.text = widget.assetModel.assetMaster?.assetType?.designType  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.traction != null) {
      tractionController.text = widget.assetModel.assetMaster?.assetType?.traction  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.gaugeType != null) {
      gaugeTypeController.text = widget.assetModel.assetMaster?.assetType?.gaugeType  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.codalLifeMonths != null) {
      codalLifeMonthsController.text = widget.assetModel.assetMaster?.assetType?.codalLifeMonths.toString()  ?? '';
    }

    if (widget.assetModel.assetMaster?.assetType?.validFlag != null) {
      validFlag.text = widget.assetModel.assetMaster?.assetType?.validFlag.toString()  ?? '';
    }

     if (widget.assetModel.assetMaster?.remarks != null) {
       remarkController.text = widget.assetModel.assetMaster?.remarks  ?? '';
     }
  }


  @override
  Widget build(BuildContext context) {
    final AssetTypeMasterController controller = Get.find<AssetTypeMasterController>();
    setValue();
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.1,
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
                final double childAspectRatio = 300 / 72;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Add/Update Asset Type Details",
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
                          label: "Asset Category",
                          controller: assetCategoryController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Asset SubCategory",
                          controller: assetSubTypeController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Asset Type",
                          controller: assetTypeController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Asset Sub Type",
                          controller: assetSubTypeController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Asset Traction",
                          controller: tractionController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Gauge Type",
                          controller: gaugeTypeController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                         CustomTextField(
                          label: "Codal Life Months",
                          controller: codalLifeMonthsController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        /*  CustomTextField(
                          label: "Owner Code",
                          controller: ownerCodeController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Owner Short Name",
                          controller: ownerShortNameController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomStaticField(
                          label: "Owner Full Name",
                          value: ownerFullNameController.text,
                          isRequired: false,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Owner Type",
                          controller: ownerTypeController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Contact Person",
                          controller: contactPersonController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomStaticField(
                          label: "Contact Email",
                          value: contactEmailController.text,
                          isRequired: false,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Contact Phone",
                          controller: contactPhoneController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),*/

                        CustomTextField(
                          label: "Remarks",
                          controller: remarkController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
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
                                    "dk": assetID.text,
                                    "assetCategory": assetCategoryController.text,
                                    "assetType": assetSubTypeController.text,
                                    "designType": designTypeController.text,
                                    "assetSubType": assetSubTypeController.text,
                                    "traction": tractionController.text,
                                    "gaugeType": gaugeTypeController.text,
                                    "codalLifeMonths": codalLifeMonthsController.text,
                                    "remarks": remarkController.text,
                                    "validFlag": validFlag.text,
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

                              controller.saveAssetTypeMasterDetail(finalData);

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
