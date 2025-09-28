import 'package:get/get.dart';
import '../models/plant_model.dart';
import '../services/mock_api_service.dart';

class MyPlantsController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<Plant> myPlants = <Plant>[].obs;
  final RxInt totalPlants = 0.obs;
  final RxInt healthyPlants = 0.obs;
  final RxInt plantsNeedingCare = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadMyPlants();
  }

  Future<void> loadMyPlants() async {
    try {
      isLoading.value = true;
      final plants = await MockApiService.getMyPlants();
      myPlants.assignAll(plants);
      updateStats();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load your plants');
    } finally {
      isLoading.value = false;
    }
  }

  void updateStats() {
    totalPlants.value = myPlants.length;
    healthyPlants.value = myPlants.where((plant) => plant.status == 'Healthy').length;
    plantsNeedingCare.value = myPlants.where((plant) => plant.status != 'Healthy').length;
  }

  Future<void> addPlant(Plant plant) async {
    myPlants.add(plant);
    updateStats();
    Get.snackbar('Success', '${plant.name} added to your collection!');
  }

  Future<void> removePlant(String plantId) async {
    myPlants.removeWhere((plant) => plant.id == plantId);
    updateStats();
    Get.snackbar('Removed', 'Plant removed from your collection');
  }

  Future<void> refreshPlants() async {
    await loadMyPlants();
  }

  Plant? getPlantById(String id) {
    try {
      return myPlants.firstWhere((plant) => plant.id == id);
    } catch (e) {
      return null;
    }
  }
}