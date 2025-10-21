import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common_function/widgets/info_rows.dart';
import '../controllers/asset_type_master_controller.dart';
import 'asset_type_edit_page.dart';

class AssetTypeCardGrid extends StatelessWidget {
  final AssetTypeMasterController controller = Get.put(AssetTypeMasterController());
  AssetTypeCardGrid({super.key});
  final List<List<Color>> gradients = [
    [Color(0xFFBBDEFB), Color(0xFF64B5F6)],
    [Color(0xFFC8E6C9), Color(0xFFA5D6A7)],
    [Color(0xFFFFE0B2), Color(0xFFFFCC80)],
    [Color(0xFFE1BEE7), Color(0xFFCE93D8)],
    [Color(0xFFFFCDD2), Color(0xFFEF9A9A)],
    [Color(0xFFB2EBF2), Color(0xFF80DEEA)],
    [Color(0xFFFFF9C4), Color(0xFFFFF59D)],
    [Color(0xFFC8E6C9), Color(0xFFB2DFDB)],
    [Color(0xFFFFE0B2), Color(0xFFFFCCBC)],
    [Color(0xFFECEFF1), Color(0xFFCFD8DC)],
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
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text(
                      "Add Asset Type",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                       await Get.dialog(AssetTypeEditPage());
                    },
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Obx(() => Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.lightBlue.shade300, width: 1)
                    ),
                      child: Text("Total Asset : ${controller.filteredAssets.length}",
                      style: TextStyle(
                        color: Colors.lightBlue.shade600,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic
                      ),),
                  )),
                ],
              ),
              SizedBox(
                width: 220,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    hintText: 'Search Name ..',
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
                      final gradient = gradients[index % gradients.length];
                      return MouseRegion(
                        cursor: SystemMouseCursors.click,
                        onEnter: (_) => controller.hoveredIndex.value = index,
                        onExit: (_) => controller.hoveredIndex.value = -1,
                        child: GestureDetector(
                          onTap: () => controller.onAssetCardTap(asset.dk.toString()),
                          child: Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: gradient,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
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
