import 'package:chatty/pages/message/controller.dart';
import 'package:get/get.dart';

class MessageBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut<MessageController>(() => MessageController());
    //Get.lazyPut<welcomeCOntroller>(WelcomeController as InstanceBuilder<WelcomeController>);
    
  }

}