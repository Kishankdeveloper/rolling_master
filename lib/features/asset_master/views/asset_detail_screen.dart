import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rollingstock/features/asset_master/models/asset_model.dart';
import 'package:rollingstock/features/asset_master/views/asset_master_edit_page.dart';
import '../../../common_function/display_items.dart';
import '../../../common_function/widgets/header.dart';

class AssetDetailScreen extends StatelessWidget {
 // final AssetMasterController controller = Get.put(AssetMasterController());
   AssetDetailScreen({super.key});

  String? getFieldValue(dynamic model, String fieldName) {
    try {
      final Map<String, dynamic> map = extractFields(model);
      return map[fieldName]?.toString();
    } catch (e) {
      return null;
    }
  }
   final AssetModel assetModel = Get.arguments['model'] as AssetModel;

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(
              context,
              'Asset Details',
              Icons.car_repair_outlined,
              true,
              false,
             null,
                  () async {
                    await Get.dialog(AssetMasterEditPage());
              },
              null
          ),
          SizedBox(
            height: 15,
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Minimum width each card should have
                const double minCardWidth = 250;

                int crossAxisCount = (constraints.maxWidth / minCardWidth).floor();
                if (crossAxisCount < 1) crossAxisCount = 1; // Ensure at least 1 column

                final items = [
                  buildInfoCard(
                    keyLabel: 'Asset No',
                    valueLabel: assetModel.assetMaster?.assetNo ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                 /* buildInfoCard(
                    keyLabel: 'Asset Type',
                    valueLabel:
                    assetModel.assetMaster?.assetType?.assetType ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Design Type',
                    valueLabel:
                    assetModel.assetMaster?.assetType?.designType ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Sub Asset Type',
                    valueLabel:
                    assetModel.assetMaster?.assetType?.assetSubType ??
                        '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Gauge Type',
                    valueLabel:
                    assetModel.assetMaster?.assetType?.gaugeType ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Codal Life Months',
                    valueLabel: assetModel.assetMaster?.assetType?.codalLifeMonths
                        ?.toString() ??
                        '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),*/
                  buildInfoCard(
                    keyLabel: 'Valid Flag',
                    valueLabel: assetModel.assetMaster?.validFlag
                        .toString() ??
                        '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                 /* buildInfoCard(
                    keyLabel: 'Owner Code',
                    valueLabel:
                    assetModel.assetMaster?.owner?.ownerCode ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Owner Short Name',
                    valueLabel:
                    assetModel.assetMaster?.owner?.ownerShortName ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Owner Full Name',
                    valueLabel:
                    assetModel.assetMaster?.owner?.ownerFullName ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Owner Type',
                    valueLabel:
                    assetModel.assetMaster?.owner?.ownerType ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Contact Person',
                    valueLabel:
                    assetModel.assetMaster?.owner?.contactPerson ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Contact Email',
                    valueLabel:
                    assetModel.assetMaster?.owner?.contactEmail ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Contact Phone',
                    valueLabel:
                    assetModel.assetMaster?.owner?.contactPhone ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Address',
                    valueLabel:
                    assetModel.assetMaster?.owner?.address ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),*/
                  buildInfoCard(
                    keyLabel: 'Depot',
                    valueLabel: assetModel.assetMaster?.depot ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Manufacturer',
                    valueLabel:
                    assetModel.assetMaster?.manufacturer ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Built Date',
                    valueLabel: assetModel.assetMaster!.builtDate.toString(),
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Commissioned Date',
                    valueLabel:
                    assetModel.assetMaster!.commissionedDate.toString(),
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Condemned Date',
                    valueLabel:
                    assetModel.assetMaster!.condemnedDate.toString(),
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Operational Status',
                    valueLabel:
                    assetModel.assetMaster!.operationalStatus.toString(),
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Remarks',
                    valueLabel: assetModel.assetMaster?.remarks ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                  buildInfoCard(
                    keyLabel: 'Created By',
                    valueLabel: assetModel.assetMaster?.createdBy ?? '--',
                    width: constraints.maxWidth / crossAxisCount - 16,
                  ),
                ];

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: (constraints.maxWidth / crossAxisCount) / 100,
                        children: items,
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Text("Asset Details :-", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.underline, fontSize: 16),
                      )
                    ],
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}
