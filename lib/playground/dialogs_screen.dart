import 'package:flutter/material.dart';

import '../widgets/dialogs/about_dialog_demo.dart';
import '../widgets/dialogs/material_banner_demo.dart';
import '../widgets/dialogs/bottom_sheet_demo.dart';
import '../widgets/dialogs/alert_dialog_demo.dart';
import '../widgets/dialogs/date_picker_demo.dart';
import '../widgets/dialogs/time_picker_demo.dart';
import '../widgets/dialogs/datetime_range_demo.dart';
import '../widgets/dialogs/popup_menu_button.dart';
import '../widgets/dialogs/snackbar_demo.dart';

class DialogsScreen extends StatelessWidget {
  const DialogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dialogs')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          AboutDialogDemo(),
          SizedBox(height: 20),

          MaterialBannerDemo(),
          SizedBox(height: 20),

          BottomSheetDemo(),
          SizedBox(height: 20),

          AlertDialogDemo(),
          SizedBox(height: 20),

          DatePickerDemo(),
          SizedBox(height: 20),

          TimePickerDemo(),
          SizedBox(height: 20),

          DatetimeRangeDemo(),
          SizedBox(height: 20),

          PopupMenuButton1(),
          SizedBox(height: 20),

          SnackbarDemo(),
        ],
      ),
    );
  }
}
