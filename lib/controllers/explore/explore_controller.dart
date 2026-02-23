import 'package:get/get.dart';

class ExploreController extends GetxController {
  // Observable variables
  final explorationItems = <ExplorationItem>[].obs;
    final previewinspocard = <ExplorationItem>[].obs;
  final isLoading = false.obs;
  final selectedItem = Rxn<ExplorationItem>();
   var currentIndex = 0.obs;

  void setIndex(int index) {
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    _loadExplorationItems();
     _previewinspo();
  }

  /// Load exploration items from API or local data
  void _loadExplorationItems() {
    isLoading.value = true;
    
    // Simulating API call delay
    Future.delayed(const Duration(milliseconds: 500), () {
      explorationItems.assignAll([
        ExplorationItem(
          id: '1',
          title: 'AI Avatar',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image1.png',
        ),
        ExplorationItem(
          id: '2',
          title: 'Comic Book',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image2.png',
        ),
        ExplorationItem(
          id: '3',
          title: 'Action Figure',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_3.png',
        ),
        ExplorationItem(
          id: '4',
          title: 'Anime',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_4.png',
        ),
        ExplorationItem(
          id: '5',
          title: 'Disney',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_5.png',
        ),
        ExplorationItem(
          id: '6',
          title: 'Model Shoot',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_6.png',
        ),
        ExplorationItem(
          id: '7',
          title: 'Fantasy',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_7.png',
        ),
        ExplorationItem(
          id: '8',
          title: 'Classic',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_8.png',
        ),
         ExplorationItem(
          id: '9',
          title: 'GTA Style ',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_9.png',
        ),
         ExplorationItem(
          id: '10',
          title: 'Military',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_10.png',
        ),
         ExplorationItem(
          id: '11',
          title: 'Tattoo Look',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_11.png',
        ),
         ExplorationItem(
          id: '12',
          title: 'Royal Portrait',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_12.png',
        ),
         ExplorationItem(
          id: '13',
          title: 'Pet Portrait',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_13.png',
        ),
         ExplorationItem(
          id: '14',
          title: 'AI Selfie',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_14.png',
        ),
         ExplorationItem(
          id: '15',
          title: 'AI Haircut',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_15.png',
        ),
         ExplorationItem(
          id: '16',
          title: 'Cartoon',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_16.png',
        ),
         ExplorationItem(
          id: '17',
          title: 'Lego Portrait',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_17.png',
        ),
         ExplorationItem(
          id: '18',
          title: 'Superhero',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_18.png',
        ),
        ExplorationItem(
          id: '19',
          title: 'Warrior',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_19.png',
        ),
        ExplorationItem(
          id: '20',
          title: 'Cyberpunk',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_20.png',
        ),

      ]);
      isLoading.value = false;
    });
  }
 void _previewinspo() {
    isLoading.value = true;
    
    // Simulating API call delay
    Future.delayed(const Duration(milliseconds: 500), () {
      previewinspocard.assignAll([
        ExplorationItem(
          id: '1',
          title: 'AI Avatar',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image1.png',
        ),
        ExplorationItem(
          id: '8',
          title: 'Renaissance...',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_8.png',
        ),
         ExplorationItem(
          id: '9',
          title: 'GAT style port...',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_9.png',
        ),
         ExplorationItem(
          id: '10',
          title: 'Anime Portrait',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_21.png',
        ),
         ExplorationItem(
          id: '17',
          title: 'Lego Portrait',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_17.png',
        ),
         ExplorationItem(
          id: '10',
          title: 'Superhero Avat...',
          imageUrl: 'assets/images/explore/Gemini_Generated_Image_22.png',
        ),
        
        
      ]);
      isLoading.value = false;
    });
  }

  /// Handle item selection
  void selectItem(ExplorationItem item) {
    selectedItem.value = item;
    // Get.snackbar(
    //   'Selected',
    //   item.title,
    //   duration: const Duration(seconds: 1),
    // );
  }

  /// Refresh exploration items
  Future<void> refreshItems() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    _loadExplorationItems();
  }
}

class ExplorationItem {
  final String id;
  final String title;
  final String imageUrl;
  
  ExplorationItem({
    required this.id,
    required this.title,
    required this.imageUrl,
  });
}