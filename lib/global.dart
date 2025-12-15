import 'package:chatty/common/services/services.dart';
import 'package:chatty/common/store/store.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Global {
  static Future init() async{
  WidgetsFlutterBinding.ensureInitialized();
  Get.put<StorageService>(StorageService());
  Get.put<UserStore>(UserStore());

  }
}

