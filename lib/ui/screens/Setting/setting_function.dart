import 'package:flutter/material.dart';
import 'package:imagine_me/ui/widgets/Settings/custom_setting_bottom_sheet.dart';

//this function only calls where you want setting bottom naviagtion sheet to open 
void openSettingBottomSheet({required BuildContext context}) {
  showModalBottomSheet(
    useSafeArea: true,
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return SettingBottomSheetWiget();
    },
  );
}
