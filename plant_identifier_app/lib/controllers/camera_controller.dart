import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/plant_model.dart';
import '../services/mock_api_service.dart';
import 'my_plants_controller.dart';

class PlantCameraController extends GetxController {
  final RxBool isProcessing = false.obs;
  final RxBool isFlashOn = false.obs;
  final Rx<Plant?> identifiedPlant = Rx<Plant?>(null);
  final RxList<Plant> similarPlants = <Plant>[].obs;
  
  final ImagePicker _picker = ImagePicker();

  Future<void> captureImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        await processImage(image.path);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture image');
    }
  }

  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        await processImage(image.path);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image from gallery');
    }
  }

  Future<void> processImage(String imagePath) async {
    try {
      isProcessing.value = true;
      
      // Simulate AI processing
      final plant = await MockApiService.identifyPlant(imagePath);
      identifiedPlant.value = plant;
      
      // Load similar plants
      final similar = await MockApiService.getSimilarPlants(plant.id);
      similarPlants.assignAll(similar);
      
    } catch (e) {
      Get.snackbar('Error', 'Failed to identify plant');
    } finally {
      isProcessing.value = false;
    }
  }

  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
  }

  Future<void> addToMyPlants() async {
    if (identifiedPlant.value != null) {
      final myPlantsController = Get.find<MyPlantsController>();
      await myPlantsController.addPlant(identifiedPlant.value!);
    }
  }

  void reset() {
    identifiedPlant.value = null;
    similarPlants.clear();
    isProcessing.value = false;
  }

  List<String> get careInstructions {
    return identifiedPlant.value?.careInstructions ?? [];
  }

  List<Plant> get plantGallery {
    // Mock gallery plants
    return similarPlants.take(9).toList();
  }
}