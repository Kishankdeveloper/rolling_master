import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/manufacture_master/controllers/manufacture_controller.dart';
import '../../../common_function/widgets/dropdown.dart';
import '../../../common_function/widgets/text.dart';

class ManufactureEdit extends StatefulWidget {
  const ManufactureEdit({super.key});

  @override
  State<ManufactureEdit> createState() => _ManufactureEditState();
}

class _ManufactureEditState extends State<ManufactureEdit> {
  final formKey = GlobalKey<FormState>();
  final ManufactureController controllers = Get.put(ManufactureController());

  final manufactureId = TextEditingController();
  final manufactureShortName = TextEditingController();
  final manufactureFullName = TextEditingController();
  final assetCategory = TextEditingController();
  final country = TextEditingController();
  final validFlag = TextEditingController();

  bool _isSubmitting = false;

  void setValue() {
    if (controllers.manufactureModel?.manufacturerId != null) {
      manufactureId.text = controllers.manufactureModel?.manufacturerId.toString() ?? "";
    }

    if (controllers.manufactureModel?.manufacturerFullName != null) {
      manufactureFullName.text = controllers.manufactureModel?.manufacturerFullName.toString() ?? "";
    }

    if (controllers.manufactureModel?.manufacturerShortName != null) {
      manufactureShortName.text = controllers.manufactureModel?.manufacturerShortName.toString() ?? "";
    }

    if (controllers.manufactureModel?.assetCategory != null) {
      assetCategory.text = controllers.manufactureModel?.assetCategory.toString() ?? "";
    }

    if (controllers.manufactureModel?.country != null) {
      country.text = controllers.manufactureModel?.country.toString() ?? "";
    }

    if (controllers.manufactureModel?.validFlag != null) {
      validFlag.text = controllers.manufactureModel?.validFlag.toString() ?? "";
    }
  }
  @override
  Widget build(BuildContext context) {
    final ManufactureController controller = Get.find<ManufactureController>();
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
                          "Add/Update Manufacture Details",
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
                              label: "Manufacture Short Name",
                              controller: manufactureShortName,
                              isRequired: true,
                              maxLength: 20,
                              width: itemWidth,
                            ),

                            CustomTextField(
                              label: "Manufacture Full Name",
                              controller: manufactureFullName,
                              isRequired: true,
                              maxLength: 30,
                              width: itemWidth,
                            ),

                            CustomDropdownField(
                              label: "Asset Type",
                              isRequired: true,
                              value: assetCategory.text.isEmpty ? null : assetCategory.text,
                              onChanged: (v) =>
                              assetCategory.text = (v)!,
                              hintText: "Select",
                              items:  ["COACH", "WAGON", "ENGINE",]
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
                              label: "Country",
                              controller: country,
                              isRequired: true,
                              maxLength: 30,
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
                                      "manufacturerId": manufactureId.text,
                                      "manufacturerShortName": manufactureShortName.text,
                                      "manufacturerFullName": manufactureFullName.text,
                                      "assetType": assetCategory.text,
                                      "country": country.text,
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

                                  controller.saveManufactureMasterDetail(finalData);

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
                  }
              )
          ),
        ),
      ),
    );
  }
}
