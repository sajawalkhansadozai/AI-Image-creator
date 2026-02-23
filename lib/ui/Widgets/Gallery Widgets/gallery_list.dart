import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';

import '../../../models/Gallery Screen/gallery_model_class.dart';

RxList<GalleryModelClass> galleryList = <GalleryModelClass>[
  GalleryModelClass(
    imagePath: AppImages.templateImage1,
    detail: AppText.galleryTemplateDetailText1,
    style: AppText.galleryTemplateStyleText1,
  ),
  GalleryModelClass(
    imagePath: AppImages.templateImage2,
    detail: AppText.galleryTemplateDetailText2,
    style: AppText.galleryTemplateStyleText2,
  ),
].obs;
