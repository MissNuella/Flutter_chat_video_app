import 'package:chatty/pages/frames/signIn/controller.dart';
import 'package:get/get.dart';

class SignInBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut<SignInController>(() => SignInController());
    
    //Get.lazyPut<welcomeController>(WelcomeController as InstanceBuilder<WelcomeController>);
    
  }

}
 