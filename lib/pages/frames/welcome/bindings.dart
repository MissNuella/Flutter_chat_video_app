import 'package:chatty/pages/frames/welcome/controller.dart';
import 'package:get/get.dart';

class WelcomeBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut<WelcomeController>(() => WelcomeController());
    //Get.lazyPut<welcomeCOntroller>(WelcomeController as InstanceBuilder<WelcomeController>);
    
  }

}