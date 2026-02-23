import 'dart:ui';
import 'package:get/get.dart';
import 'package:imagine_me/ui/screens/Gallery%20Screen/empty_gallery_screen.dart';

import '../ui/widgets/Gallery Widgets/gallery_list.dart';

class GalleryController extends GetxController {
  //for menu
  var isMenuVisible = false.obs;
  Offset menuPosition = Offset.zero;

  //for preview
  var isPreviewVisible = false.obs;
  String previewImagePath = '';
  String previewStyle = '';

  //for selection mode
  RxBool isSelectionMode = false.obs;
  RxList<int> selectedItems = <int>[].obs;

  var selectedMenuIndex = (-1).obs;
  var selectedIndex = RxnInt();

  void openMenu(int index, Offset position) {
    selectedMenuIndex.value = index;
    menuPosition = position;
    isMenuVisible.value = true;
  }

  void closeMenu() {
    selectedMenuIndex.value = -1;
    isMenuVisible.value = false;
  }

  void openPreview(String imagePath, String style) {
    previewImagePath = imagePath;
    previewStyle = style;
    isPreviewVisible.value = true;
  }

  void closePreview() {
    isPreviewVisible.value = false;
    previewImagePath = '';
    previewStyle = '';
  }

  //select mode toggle
  void toggleSelectionMode() {
    isSelectionMode.value = !isSelectionMode.value;
    if (!isSelectionMode.value) {
      closeMenu();
    } else {
      selectedItems.clear();
    }
  }

  //select and deselect  selection
  void toggleItemSelection(int index) {
    if (selectedItems.contains(index)) {
      selectedItems.remove(index);
    } else {
      selectedItems.add(index);
    }
  }

  //for single selection
  void selectItem(int index) {
    if (selectedIndex.value == index) {
      selectedIndex.value = null;
    } else {
      selectedIndex.value = index;
    }
  }

  void selectAll() {
    selectedItems.assignAll(List<int>.generate(galleryList.length, (i) => i));
  }

  // Unselect all
  void unselectAll() {
    selectedItems.clear();
  }

  void deleteSelectedItems() {
    selectedItems.sort(); // ensure order
    for (int i = selectedItems.length - 1; i >= 0; i--) {
      int index = selectedItems[i];
      galleryList.removeAt(index);
    }
    selectedItems.clear();
    isSelectionMode.value = false;

    //  After deletion, check if the list is empty , then it navigate to empty gallery screen
    if (galleryList.isEmpty) {
      Future.delayed(Duration(milliseconds: 100), () {
        Get.off(() => EmptyGalleryScreen());
      });
    }
  }
}
