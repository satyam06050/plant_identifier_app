import 'package:get/get.dart';
import '../models/plant_model.dart';
import '../services/mock_api_service.dart';

class HomeController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<Plant> trendingPlants = <Plant>[].obs;
  final RxString userName = 'Plant Explorer'.obs;
  final RxString greeting = 'Good Morning'.obs;

  @override
  void onInit() {
    super.onInit();
    loadTrendingPlants();
    updateGreeting();
  }

  void updateGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      greeting.value = 'Good Morning';
    } else if (hour < 17) {
      greeting.value = 'Good Afternoon';
    } else {
      greeting.value = 'Good Evening';
    }
  }

  Future<void> loadTrendingPlants() async {
    try {
      isLoading.value = true;
      final plants = await MockApiService.getTrendingPlants();
      trendingPlants.assignAll(plants);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load trending plants');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await loadTrendingPlants();
  }
}