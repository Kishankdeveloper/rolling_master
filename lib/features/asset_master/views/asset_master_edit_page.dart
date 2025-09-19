import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:rollingstock/common_function/widgets/text.dart';
import 'package:rollingstock/features/asset_master/controllers/asset_master_controller.dart';

import '../../../common_function/widgets/datepicker.dart';
import '../../../common_function/widgets/dropdown.dart';
import '../../../common_function/widgets/text_static.dart';

class AssetMasterEditPage extends StatefulWidget {
  const AssetMasterEditPage({super.key});

  @override
  State<AssetMasterEditPage> createState() => _AssetMasterEditPageState();
}

class _AssetMasterEditPageState extends State<AssetMasterEditPage> {
  final formKey = GlobalKey<FormState>();
  final AssetMasterController controller = Get.put(AssetMasterController());
  // Text Controllers
  final assetNoController = TextEditingController();
  final assetCategoryController = TextEditingController();
  final assetTypeController = TextEditingController();
  final designTypeController = TextEditingController();
  final assetSubTypeController = TextEditingController();
  final tractionController = TextEditingController();
  final gaugeTypeController = TextEditingController();
  final codalLifeMonthsController = TextEditingController();
  /*---------------------------------------------------not required fields--------------------------------------*/
  final depotController = TextEditingController();
  final ownerCodeController = TextEditingController();
  final ownerShortNameController = TextEditingController();
  final ownerFullNameController = TextEditingController();
  final ownerTypeController = TextEditingController();
  final contactPersonController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactPhoneController = TextEditingController();
  final addressController = TextEditingController();
  final manufacturerController = TextEditingController();
  /*final builtDateController = TextEditingController();
  final commissionedDateController = TextEditingController();
  final condemnedDateController = TextEditingController();*/
  final remarksController = TextEditingController();
  final createdByController = TextEditingController();
  final operationalStatusController = TextEditingController();
  String assetID = '';
  /*---------------------------------------------------not required fields--------------------------------------*/
  final validFlag = TextEditingController();

  DateTime? commissioningDate;
  DateTime? builtDate;
  DateTime? condemnationDate;


  bool _isSubmitting = false;

  Future<void> _selectDate(
      BuildContext context,
      String label,
      Function(DateTime) onSelected,
      ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null) onSelected(picked);
  }

  int count = 0;
  void setValue(
      ) {

    // Assign dropdowns (RxnString to non-reactive)

    if (controller.assetModel?.assetMaster?.assetNo != null) {
      assetNoController.text = controller.assetModel?.assetMaster?.assetNo  ?? '';
    }

   /* if (controller.assetModel?.assetMaster?.assetType?.assetType != null) {
        assetTypeController.text = controller.assetModel?.assetMaster?.assetType?.assetType  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.assetCategory != null) {
      assetCategoryController.text = controller.assetModel?.assetMaster?.assetType?.assetCategory  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.assetSubType != null) {
      assetSubTypeController.text = controller.assetModel?.assetMaster?.assetType?.assetSubType  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.designType != null) {
      designTypeController.text = controller.assetModel?.assetMaster?.assetType?.designType  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.traction != null) {
      tractionController.text = controller.assetModel?.assetMaster?.assetType?.traction  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.gaugeType != null) {
      gaugeTypeController.text = controller.assetModel?.assetMaster?.assetType?.gaugeType  ?? '';
    }

    if (controller.assetModel?.assetMaster?.assetType?.codalLifeMonths != null) {
      codalLifeMonthsController.text = controller.assetModel?.assetMaster?.assetType?.codalLifeMonths.toString()  ?? '';
    }
*/
    if (controller.assetModel?.assetMaster?.assetType?.validFlag != null) {
      validFlag.text = controller.assetModel?.assetMaster?.assetType?.validFlag.toString()  ?? '';
    }
    /*---------------------------------------------------not required fields--------------------------------------*/
    /*if (controller.assetModel?.assetMaster?.owner?.ownerCode != null) {
      ownerCodeController.text = controller.assetModel?.assetMaster?.owner?.ownerCode  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.ownerShortName != null) {
      ownerShortNameController.text = controller.assetModel?.assetMaster?.owner?.ownerShortName  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.ownerFullName != null) {
      ownerFullNameController.text = controller.assetModel?.assetMaster?.owner?.ownerFullName  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.ownerType != null) {
      ownerTypeController.text = controller.assetModel?.assetMaster?.owner?.ownerType  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.contactPerson != null) {
      contactPersonController.text = controller.assetModel?.assetMaster?.owner?.contactPerson  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.contactPhone != null) {
      contactPhoneController.text = controller.assetModel?.assetMaster?.owner?.contactPhone  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.contactEmail != null) {
      contactEmailController.text = controller.assetModel?.assetMaster?.owner?.contactEmail  ?? '';
    }

    if (controller.assetModel?.assetMaster?.owner?.address != null) {
      addressController.text = controller.assetModel?.assetMaster?.owner?.address  ?? '';
    }
*/
    if (controller.assetModel?.assetMaster?.depot != null) {
      depotController.text = controller.assetModel?.assetMaster?.depot  ?? '';
    }

    if (controller.assetModel?.assetMaster?.manufacturer != null) {
      manufacturerController.text = controller.assetModel?.assetMaster?.manufacturer  ?? '';
    }

    if (controller.assetModel?.assetMaster?.builtDate != null) {
      builtDate = DateTime.tryParse(controller.assetModel!.assetMaster!.builtDate.toString());
    }

    if (controller.assetModel?.assetMaster?.commissionedDate != null) {
      commissioningDate = DateTime.tryParse(controller.assetModel!.assetMaster!.commissionedDate.toString());
    }

    if (controller.assetModel?.assetMaster?.condemnedDate != null) {
      condemnationDate = DateTime.tryParse(controller.assetModel!.assetMaster!.condemnedDate.toString());
    }

    if (controller.assetModel?.assetMaster?.remarks != null) {
      remarksController.text = controller.assetModel?.assetMaster?.remarks  ?? '';
    }

    if (controller.assetModel?.assetMaster?.createdBy != null) {
      createdByController.text = controller.assetModel?.assetMaster?.createdBy  ?? '';
    }

    if (controller.assetModel?.assetMaster?.operationalStatus != null) {
      operationalStatusController.text = controller.assetModel?.assetMaster?.operationalStatus  ?? '';
    }

    if (controller.assetModel?.assetMaster?.dk != null) {
      assetID = controller.assetModel?.assetMaster?.dk.toString()  ?? '';
    }

    /*---------------------------------------------------not required fields--------------------------------------*/
    // Image fields
    // frontImage = controller.frontImage.value;
    // backImage = controller.backImage.value;
    // endPannelImage = controller.endPannelImage.value;
    // builtPlateImage = controller.builtPlateImage.value;
  }

  @override
  Widget build(BuildContext context) {
    final AssetMasterController controller = Get.find<AssetMasterController>();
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

                // decide number of columns on breakpoints (adjust as needed)
                final int crossAxisCount = maxWidth >= 1100
                    ? 3
                    : maxWidth >= 700
                    ? 2
                    : 1;

                // compute available width per item (subtract total spacing between columns)
                final double totalSpacing = (crossAxisCount - 1) * spacing;
                final double itemWidth = (maxWidth - totalSpacing) / crossAxisCount;

                // adjust childAspectRatio so GridView children height looks good
                // Here we assume ~72 px height for a field; tweak if your CustomTextField is taller
                final double childAspectRatio = 300 / 72;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Add/Update Asset Details",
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
                          label: "Asset No",
                          isRequired: false,
                          maxLength: 6,
                          controller: assetNoController,
                          width: 300,
                        ),
                       /* CustomTextField(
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
                        ),*/
                       /* CustomTextField(
                          label: "Codal Life Months",
                          controller: codalLifeMonthsController,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),*/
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
                          label: "Depot",
                          controller: depotController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Manufacturer",
                          controller: manufacturerController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Operational Status",
                          controller: operationalStatusController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomDateField(
                          label: "Commissioned Date",
                          date: commissioningDate,
                          isRequired: true,
                          width: 300,
                          onTap: () =>
                              _selectDate(context, "Commissioned Date", (d) {
                                setState(() => commissioningDate = d);
                              }),
                        ),
                        CustomDateField(
                          label: "Condemned Date",
                          date: condemnationDate,
                          isRequired: true,
                          width: 300,
                          onTap: () =>
                              _selectDate(context, "Condemned Date", (d) {
                                setState(() => condemnationDate = d);
                              }),
                        ),
                      /*  CustomStaticField(
                          label: "Address",
                          value: addressController.text,
                          isRequired: false,
                          width: 300,
                        ),*/
                        CustomDateField(
                          label: "Built Date",
                          date: builtDate,
                          isRequired: true,
                          width: 300,
                          onTap: () =>
                              _selectDate(context, "Built Date", (d) {
                                setState(() => builtDate = d);
                              }),
                        ),
                        CustomTextField(
                          label: "Valid Flag",
                          controller: validFlag,
                          isRequired: true,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Remarks",
                          controller: remarksController,
                          isRequired: false,
                          maxLength: 15,
                          width: 300,
                        ),
                        CustomTextField(
                          label: "Created By",
                          controller: createdByController,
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
                                  "dk" : assetID,
                                  "assetNo": assetNoController.text,
                                 "depot": depotController.text,
                                 "manufacturer": manufacturerController.text,
                                 "builtDate": builtDate?.toIso8601String(),
                                 "commissionedDate": commissioningDate?.toIso8601String(),
                                 "condemnedDate": condemnationDate?.toIso8601String(),
                                  "operationalStatus": operationalStatusController.text,
                                  "validFlag" :validFlag.text,
                                 "remarks": remarksController.text,
                                 "createdBy": createdByController.text,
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

                              controller.saveAssetMasterDetail(finalData);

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
