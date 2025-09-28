import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plant_identifier_app/screens/camera_screen.dart';
import 'package:plant_identifier_app/screens/main_navigation.dart';
import '../theme/app_theme.dart';

class PlantResultScreen extends StatefulWidget {
  final String imagePath;

  PlantResultScreen({required this.imagePath});

  @override
  _PlantResultScreenState createState() => _PlantResultScreenState();
}

class _PlantResultScreenState extends State<PlantResultScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppTheme.primaryGreen,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Get.to(() => MainNavigation()),
              //onPressed: () => Get.back(),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.favorite_border, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: FileImage(File(widget.imagePath)),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.3),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plant Name and Info
                  Text(
                    'Monstera Deliciosa',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Swiss Cheese Plant',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.lightText,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 24),

                  // Info Cards
                  Row(
                    children: [
                      Expanded(child: _buildInfoCard('Family', 'Araceae')),
                      SizedBox(width: 16),
                      Expanded(
                        child: _buildInfoCard('Origin', 'Central America'),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard('Light', 'Bright Indirect'),
                      ),
                      SizedBox(width: 16),
                      Expanded(child: _buildInfoCard('Water', 'Weekly')),
                    ],
                  ),
                  SizedBox(height: 32),

                  // Tabs
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppTheme.beige,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      indicatorPadding: EdgeInsets.symmetric(vertical: 10),
                      labelColor: Colors.white,
                      unselectedLabelColor: AppTheme.darkText,
                      labelStyle: TextStyle(fontWeight: FontWeight.w600),
                      tabs: [
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Tab(text: 'Care Tips'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Tab(text: 'Similar'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Tab(text: 'Gallery'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),

                  // Tab Content
                  Container(
                    height: 300,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildCareTab(),
                        _buildSimilarTab(),
                        _buildGalleryTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            Get.snackbar(
              'Success',
              'Plant added to your collection!',
              backgroundColor: AppTheme.primaryGreen,
              colorText: Colors.white,
            );
          },
          child: Text(
            'Add to My Plants',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppTheme.lightText),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildCareTab() {
    return ListView(
      children: [
        _buildCareTip('💧', 'Watering', 'Water when top inch of soil is dry'),
        _buildCareTip('☀️', 'Light', 'Bright, indirect sunlight'),
        _buildCareTip('🌡️', 'Temperature', '65-80°F (18-27°C)'),
        _buildCareTip('💨', 'Humidity', '40-60% humidity preferred'),
      ],
    );
  }

  Widget _buildCareTip(String emoji, String title, String description) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(emoji, style: TextStyle(fontSize: 24)),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimilarTab() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildSimilarPlant('Monstera Adansonii'),
        _buildSimilarPlant('Philodendron'),
        _buildSimilarPlant('Pothos'),
        _buildSimilarPlant('Fiddle Leaf Fig'),
      ],
    );
  }

  Widget _buildSimilarPlant(String name) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.beige,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Center(
                child: Icon(Icons.eco, size: 48, color: AppTheme.primaryGreen),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              name,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryTab() {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: List.generate(9, (index) {
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.beige,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.image, color: AppTheme.primaryGreen, size: 32),
        );
      }),
    );
  }
}
