import 'package:get/get.dart';
import '../models/plant_model.dart';
import '../models/category_model.dart';
import '../services/mock_api_service.dart';

class ExploreController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;
  final RxList<PlantCategory> categories = <PlantCategory>[].obs;
  final RxList<Plant> trendingPlants = <Plant>[].obs;
  final RxList<Plant> searchResults = <Plant>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadExploreData();
  }

  Future<void> loadExploreData() async {
    try {
      isLoading.value = true;
      final categoriesData = await MockApiService.getCategories();
      final trendingData = await MockApiService.getTrendingPlants();
      
      categories.assignAll(categoriesData);
      trendingPlants.assignAll(trendingData);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load explore data');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchPlants(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      isSearching.value = false;
      return;
    }

    try {
      isSearching.value = true;
      searchQuery.value = query;
      final results = await MockApiService.searchPlants(query);
      searchResults.assignAll(results);
    } catch (e) {
      Get.snackbar('Error', 'Search failed');
    } finally {
      isSearching.value = false;
    }
  }

  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
    isSearching.value = false;
  }

  Future<void> refreshData() async {
    await loadExploreData();
  }

  void onCategoryTap(PlantCategory category) {
    Get.snackbar(
      category.name,
      '${category.plantCount} plants available',
      duration: Duration(seconds: 2),
    );
  }

  void onTrendingPlantTap(Plant plant) {
    // Navigate to plant detail or show info
    Get.snackbar(
      plant.name,
      plant.scientificName,
      duration: Duration(seconds: 2),
    );
  }
}