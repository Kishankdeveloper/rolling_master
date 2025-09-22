import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common_function/widgets/info_rows.dart';
import '../controllers/asset_type_master_controller.dart';

class AssetTypeCardGrid extends StatelessWidget {
  final AssetTypeMasterController controller = Get.put(AssetTypeMasterController());
  AssetTypeCardGrid({super.key});
  final List<Color> cardColors = [
    Color(0xFFE3F2FD),
    Color(0xFFF1F8E9),
    Color(0xFFFFF3E0),
    Color(0xFFF3E5F5),
    Color(0xFFFFEBEE),
    Color(0xFFE0F7FA),
    Color(0xFFFFFDE7),
    Color(0xFFE8F5E9),
    Color(0xFFFBE9E7),
    Color(0xFFECEFF1),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => Text("Total Asset Count : ${controller.filteredAssets.length}")),
              SizedBox(
                width: 220,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    hintText: 'Search Asset Category ..',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                    prefixIcon: Icon(Icons.search, size: 20),
                  ),
                  onChanged: (value) =>
                  controller.searchQuery.value = value.trim().toLowerCase(),
                ),
              ),
            ],
          ),
        ),
        Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.filteredAssets.isEmpty) {
                return Center(
                  child: Text(
                    "No asset type found for your Shed",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                );
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    itemCount: controller.filteredAssets.length,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 330,
                      mainAxisExtent: 210,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final asset = controller.filteredAssets[index];
                      final cardColor = cardColors[index % cardColors.length];
                      return MouseRegion(
                        cursor: SystemMouseCursors.click,
                        onEnter: (_) => controller.hoveredIndex.value = index,
                        onExit: (_) => controller.hoveredIndex.value = -1,
                        child: GestureDetector(
                   //       onTap: () => controller.onAssetCardTap(asset.assetCategory!),
                          child: Card(
                            color: cardColor,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          asset.assetType ?? '--',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF263238),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        SizedBox(width: 12),
                                        InfoRow("Design Type:", asset.designType ?? '--'),
                                        InfoRow("Asset Sub Type:", asset.assetSubType ?? '--'),
                                        InfoRow(
                                          "Traction",
                                          asset.traction ?? '--',
                                        ),
                                        InfoRow(
                                          "Gauge Type:",
                                          asset.gaugeType ?? '--',
                                        ),
                                        InfoRow(
                                          "Is Valid",
                                         '${ asset.validFlag ?? false}',
                                        ),
                                        InfoRow(
                                          "Remark",
                                          asset.remarks ?? '--',
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            })
        )
      ],
    );
  }
}
