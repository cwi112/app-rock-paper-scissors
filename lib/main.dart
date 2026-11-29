import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/utils/asset_licenses.dart';

void main() {
  AssetLicenses.register();
  runApp(const RpsApp());
}
