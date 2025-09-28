import 'package:get/get.dart';
import 'home_controller.dart';
import 'my_plants_controller.dart';
import 'explore_controller.dart';
import 'blogs_controller.dart';
import 'camera_controller.dart';

class AppController extends GetxController {
  static AppController get to => Get.find();

  @override
  void onInit() {
    super.onInit();
    initializeControllers();
  }

  void initializeControllers() {
    // Initialize all controllers
    Get.put(HomeController());
    Get.put(MyPlantsController());
    Get.put(ExploreController());
    Get.put(BlogsController());
    Get.put(PlantCameraController());
  }

  // Global app state
  final RxBool isOnline = true.obs;
  final RxBool isDarkMode = false.obs;
  final RxString appVersion = '1.0.0'.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }

  void checkConnectivity() {
    // Mock connectivity check
    isOnline.value = true;
  }

  Future<void> refreshAllData() async {
    try {
      await Future.wait([
        Get.find<HomeController>().refreshData(),
        Get.find<MyPlantsController>().refreshPlants(),
        Get.find<ExploreController>().refreshData(),
        Get.find<BlogsController>().refreshBlogs(),
      ]);
      Get.snackbar('Success', 'All data refreshed');
    } catch (e) {
      Get.snackbar('Error', 'Failed to refresh data');
    }
  }
}