import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../controllers/my_plants_controller.dart';
import '../widgets/loading_widget.dart';

class MyPlantsScreen extends StatelessWidget {
  final MyPlantsController controller = Get.find<MyPlantsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Plants',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppTheme.darkText,
        actions: [IconButton(icon: Icon(Icons.search), onPressed: () {})],
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryGreen.withOpacity(0.1),
                    AppTheme.beige,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Obx(() => _buildStatItem(context, '${controller.totalPlants.value}', 'Total Plants')),
                  Container(
                    width: 1,
                    height: 40,
                    color: AppTheme.lightText.withOpacity(0.3),
                  ),
                  Obx(() => _buildStatItem(context, '${controller.healthyPlants.value}', 'Healthy')),
                  Container(
                    width: 1,
                    height: 40,
                    color: AppTheme.lightText.withOpacity(0.3),
                  ),
                  Obx(() => _buildStatItem(context, '${controller.plantsNeedingCare.value}', 'Need Care')),
                ],
              ),
            ),
            SizedBox(height: 24),

            // Plants Grid
            Text(
              'Your Collection',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return LoadingWidget(message: 'Loading your plants...');
                }
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: controller.myPlants.length,
                  itemBuilder: (context, index) {
                    return _buildPlantCard(context, controller.myPlants[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.snackbar(
            'Add Plant',
            'Navigate to camera to add a new plant',
            backgroundColor: AppTheme.primaryGreen,
            colorText: Colors.white,
          );
        },
        backgroundColor: AppTheme.primaryGreen,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            color: AppTheme.primaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildPlantCard(BuildContext context, plant) {
    final bool needsCare = plant.status != 'Healthy';

    return GestureDetector(
      onTap: () {
        Get.snackbar(
          plant.name,
          'Status: ${plant.status}',
          backgroundColor: needsCare ? Colors.orange : AppTheme.primaryGreen,
          colorText: Colors.white,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant Image
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.beige,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.eco,
                        size: 48,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                    if (needsCare)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Plant Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      plant.name,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: needsCare
                            ? Colors.orange.withOpacity(0.1)
                            : AppTheme.primaryGreen.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        plant.status,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: needsCare
                              ? Colors.orange
                              : AppTheme.primaryGreen,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

