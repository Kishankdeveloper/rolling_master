import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/models/asset_model.dart';
import '../../../common_function/widgets/dropdown.dart';
import '../../../common_function/widgets/text.dart';
import '../controllers/asset_type_master_controller.dart';

class AssetTypeEditPage extends StatefulWidget {
  const AssetTypeEditPage({super.key});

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

    if (controller.assetTypeModel?.dk != null) {
      assetID.text = controller.assetTypeModel?.dk.toString()  ?? '';
    }

     if (controller.assetTypeModel?.assetType != null) {
        assetTypeController.text = controller.assetTypeModel?.assetType  ?? '';
    }

    if (controller.assetTypeModel?.assetCategory != null) {
      assetCategoryController.text = controller.assetTypeModel?.assetCategory  ?? '';
    }

    if (controller.assetTypeModel?.assetSubType != null) {
      assetSubTypeController.text = controller.assetTypeModel?.assetSubType  ?? '';
    }

    if (controller.assetTypeModel?.designType != null) {
      designTypeController.text = controller.assetTypeModel?.designType  ?? '';
    }

    if (controller.assetTypeModel?.traction != null) {
      tractionController.text = controller.assetTypeModel?.traction  ?? '';
    }

    if (controller.assetTypeModel?.gaugeType != null) {
      gaugeTypeController.text = controller.assetTypeModel?.gaugeType  ?? '';
    }

    if (controller.assetTypeModel?.codalLifeMonths != null) {
      codalLifeMonthsController.text = controller.assetTypeModel?.codalLifeMonths.toString()  ?? '';
    }

    if (controller.assetTypeModel?.validFlag != null) {
      validFlag.text = controller.assetTypeModel?.validFlag.toString()  ?? '';
    }

     if (controller.assetTypeModel?.remarks != null) {
       remarkController.text = controller.assetTypeModel?.remarks  ?? '';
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
                        CustomDropdownField(
                          label: "Asset Category",
                          isRequired: true,
                          value: assetCategoryController.text.isEmpty ? null : assetCategoryController.text,
                          onChanged: (v) =>
                          assetCategoryController.text = (v)!,
                          hintText: "Select",
                          items:  ["COACH", "WAGON", "ENGINE"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomDropdownField(
                          label: "Asset Type",
                          isRequired: true,
                          value: assetTypeController.text.isEmpty ? null : assetTypeController.text,
                          onChanged: (v) =>
                          assetTypeController.text = (v as String?)!,
                          hintText: "Select",
                          items:  ["EMU", "DEMU", "MEMU", "LHB", "ICF", "TC"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomDropdownField(
                          label: "Asset Sub Type",
                          isRequired: true,
                          value: assetSubTypeController.text.isEmpty ? null : assetSubTypeController.text,
                          onChanged: (v) =>
                          assetSubTypeController.text = (v)!,
                          hintText: "Select",
                          items:  ["YFS", "BYSZZ", "EWDMCS1", "YSSZ", "EMU", "ACEMUB", "ACDCEMUD", "EWMCSAC", "TC", "S/DMU", "SMN/DMU", "GSRDMU", "DTC", "DTC2", "TCV", "TCAC", "SPICAC", "GSLRDMU", "DDTC1JK", "DDPC2", "DPC2JK", "DDPC3"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomDropdownField(
                          label: "Asset Traction",
                          isRequired: true,
                          value: tractionController.text.isEmpty ? null : tractionController.text,
                          onChanged: (v) =>
                          tractionController.text = (v)!,
                          hintText: "Select",
                          items:  ["Electric", "Diesel"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomDropdownField(
                          label: "Design Type",
                          isRequired: true,
                          value: designTypeController.text.isEmpty ? null : designTypeController.text,
                          onChanged: (v) =>
                          designTypeController.text = (v)!,
                          hintText: "Select",
                          items:  ["TC", "DTC", "DMC", "NDMC", "MC", "AC 3-Tier"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          width: 300,
                        ),

                        CustomDropdownField(
                          label: "Gauge Type",
                          isRequired: true,
                          value: gaugeTypeController.text.isEmpty ? null : gaugeTypeController.text,
                          onChanged: (v) =>
                          gaugeTypeController.text = (v)!,
                          hintText: "Select",
                          items:  ["BG"]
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
                          label: "Codal Life Months",
                          controller: codalLifeMonthsController,

                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),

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
                                    "assetType": assetTypeController.text,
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
