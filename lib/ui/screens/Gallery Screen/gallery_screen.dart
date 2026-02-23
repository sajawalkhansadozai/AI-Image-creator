import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:get/state_manager.dart';
import 'package:imagine_me/controller/gallery_controller.dart';
import 'package:imagine_me/ui/screens/Setting/setting_function.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text.dart';

import '../../widgets/Gallery Widgets/custom_Delete_button.dart';
import '../../widgets/Gallery Widgets/gallery_list.dart';
import '../../widgets/Gallery Widgets/gallery_list_tile.dart';
import '../../widgets/Gallery Widgets/gallery_preview.dart';
import '../../widgets/Gallery Widgets/menu_widget.dart';
import '../../widgets/Gallery Widgets/selection_mode_wdget.dart';
import '../../widgets/Gallery Widgets/custom_app_bar.dart';
import 'package:flutter/services.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _GalleryScreenState();
  }
}

class _GalleryScreenState extends State<GalleryScreen> {
  final GalleryController controller = Get.put(GalleryController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(60),
              child: customAppBar(
                containerText: AppText.proText,
                context: context,
                onProButtonTap: () {},
                onSettingTap: () {
                  openSettingBottomSheet(context: context);
                },
              ),
            ),
            body: Column(
              children: [
                //subtitle
                GallerySubTitleBar(
                  controller: controller,
                  height: height,
                  width: width,
                ),
                //main content
                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount: galleryList.length,
                      itemBuilder: (context, index) {
                        return Obx(() {
                          final gallerylist = galleryList[index];
                          bool isSelected = controller.selectedItems.contains(
                            index,
                          );
                          return Row(
                            children: [
                              //check box if selection mode on
                              if (controller.isSelectionMode.value)
                                Padding(
                                  padding: EdgeInsetsGeometry.only(
                                    left: width * 0.05,
                                  ),
                                  child: GestureDetector(
                                    onTap: () =>
                                        controller.toggleItemSelection(index),
                                    child: Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                        color: !isSelected
                                            ? AppColors.whitishColor
                                            : AppColors
                                                  .purpleButtonGradientColor,
                                        border: Border.all(
                                          width: 1,
                                          color: AppColors.lightPurpleColor,
                                        ),
                                      ),
                                      child: isSelected
                                          ? Center(
                                              child: Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                                ),
                              //list of content
                              Expanded(
                                child: galleryListTile(
                                  context: context,
                                  detail: gallerylist.detail,
                                  style: gallerylist.style,
                                  imagePath: gallerylist.imagePath,
                                  onMenuTap: (pos) {
                                    controller.openMenu(index, pos);
                                  },
                                ),
                              ),
                            ],
                          );
                        });
                      },
                    ),
                  ),
                ),
                //bottom Delete btn when  item is selected
                GalleryDeleteButton(
                  controller: controller,
                  height: height,
                  width: width,
                  onDeleteButtonPressed: () {
                    controller.deleteSelectedItems();
                    Get.back();
                    Get.snackbar(
                      "Deleted",
                      "Selected items removed successfully!",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
              ],
            ),
          ),

          // menu popup shows
          Obx(() {
            if (!controller.isMenuVisible.value) return SizedBox.shrink();
            final pos = controller.menuPosition;
            final menuWidth = width * 0.45;

            // Offset relative to the tile
            double left = pos.dx - menuWidth / 2; // center menu near the tile
            double top = pos.dy + 30; // small gap below the tile

            // Ensure menu stays inside screen
            if (left < 10) left = 10;
            if (left + menuWidth > width) left = width - menuWidth - 65;
            if (top < 10) top = 10;
            return Positioned.fill(
              child: GestureDetector(
                onTap: controller.closeMenu,
                child: Stack(
                  children: [
                    Container(
                      width: width,
                      height: height,
                      color: Color.fromRGBO(2, 0, 24, 0.25),
                    ),
                    Positioned(
                      left: left,
                      top: top,
                      child: Material(
                        color: Colors.transparent,
                        child: MenuWidget(
                          onShareTap: () {},
                          onDeleteTap: () {
                            controller.selectedItems.clear();
                            controller.selectedItems.add(
                              controller.selectedMenuIndex.value,
                            ); //selected item index
                            controller.deleteSelectedItems(); // delete item
                            controller.closeMenu(); // close menu popup

                            Get.snackbar(
                              "Deleted",
                              "Selected items removed.",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          onDownloadImageTap: () {},
                          onPreviewTap: () {
                            controller.openPreview(
                              galleryList[controller.selectedMenuIndex.value]
                                  .imagePath,
                              galleryList[controller.selectedMenuIndex.value]
                                  .style,
                            );
                            controller.closeMenu();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          //preview screen shows
          Obx(() {
            if (!controller.isPreviewVisible.value) return SizedBox.shrink();
            return Positioned.fill(
              child: GestureDetector(
                onTap: controller.closePreview, // tap outside closes preview
                child: Container(
                  width: width,
                  height: height,
                  color: Color.fromRGBO(2, 0, 24, 0.25),
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.2),
                      Center(
                        child: GalleryPreview(
                          imagePath: controller.previewImagePath,
                          style: controller.previewStyle,
                          onClosebtn: controller.closePreview,
                          onCopyTap: () {
                            Clipboard.setData(
                              ClipboardData(text: AppText.promptDetailText),
                            );
                            Get.snackbar(
                              "Copied",
                              "Prompt copied to clipboard!",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ).paddingSymmetric(horizontal: 8),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
