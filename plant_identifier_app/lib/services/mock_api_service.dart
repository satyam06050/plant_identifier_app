import 'dart:convert';
import '../models/plant_model.dart';
import '../models/blog_model.dart';
import '../models/category_model.dart';

class MockApiService {
  static const Duration _mockDelay = Duration(milliseconds: 800);

  // Mock Plants Data
  static const String _plantsJson = '''
  [
    {
      "id": "1",
      "name": "Monstera Deliciosa",
      "scientificName": "Monstera deliciosa",
      "family": "Araceae",
      "origin": "Central America",
      "lightRequirement": "Bright Indirect",
      "waterRequirement": "Weekly",
      "status": "Healthy",
      "imageUrl": "https://example.com/monstera.jpg",
      "careInstructions": [
        "Water when top inch of soil is dry",
        "Provide bright, indirect sunlight",
        "Maintain 65-80°F temperature",
        "Keep humidity at 40-60%"
      ],
      "gallery": [
        "https://example.com/monstera1.jpg",
        "https://example.com/monstera2.jpg",
        "https://example.com/monstera3.jpg"
      ]
    },
    {
      "id": "2",
      "name": "Snake Plant",
      "scientificName": "Sansevieria trifasciata",
      "family": "Asparagaceae",
      "origin": "West Africa",
      "lightRequirement": "Low to Bright",
      "waterRequirement": "Bi-weekly",
      "status": "Needs Water",
      "imageUrl": "https://example.com/snake.jpg",
      "careInstructions": [
        "Water every 2-3 weeks",
        "Tolerates low light conditions",
        "Prefers dry soil between waterings",
        "Very low maintenance"
      ],
      "gallery": [
        "https://example.com/snake1.jpg",
        "https://example.com/snake2.jpg"
      ]
    },
    {
      "id": "3",
      "name": "Fiddle Leaf Fig",
      "scientificName": "Ficus lyrata",
      "family": "Moraceae",
      "origin": "Western Africa",
      "lightRequirement": "Bright Indirect",
      "waterRequirement": "Weekly",
      "status": "Healthy",
      "imageUrl": "https://example.com/fiddle.jpg",
      "careInstructions": [
        "Water when top 2 inches of soil are dry",
        "Needs bright, filtered light",
        "Rotate weekly for even growth",
        "Wipe leaves regularly"
      ],
      "gallery": [
        "https://example.com/fiddle1.jpg",
        "https://example.com/fiddle2.jpg",
        "https://example.com/fiddle3.jpg"
      ]
    },
    {
      "id": "4",
      "name": "Pothos",
      "scientificName": "Epipremnum aureum",
      "family": "Araceae",
      "origin": "French Polynesia",
      "lightRequirement": "Low to Medium",
      "waterRequirement": "Weekly",
      "status": "Healthy",
      "imageUrl": "https://example.com/pothos.jpg",
      "careInstructions": [
        "Water when soil feels dry",
        "Thrives in various light conditions",
        "Trim regularly to maintain shape",
        "Easy to propagate"
      ],
      "gallery": [
        "https://example.com/pothos1.jpg",
        "https://example.com/pothos2.jpg"
      ]
    },
    {
      "id": "5",
      "name": "Peace Lily",
      "scientificName": "Spathiphyllum",
      "family": "Araceae",
      "origin": "Tropical Americas",
      "lightRequirement": "Medium",
      "waterRequirement": "Twice Weekly",
      "status": "Needs Light",
      "imageUrl": "https://example.com/peace.jpg",
      "careInstructions": [
        "Keep soil consistently moist",
        "Prefers medium, indirect light",
        "Mist leaves regularly",
        "Remove dead flowers"
      ],
      "gallery": [
        "https://example.com/peace1.jpg",
        "https://example.com/peace2.jpg"
      ]
    },
    {
      "id": "6",
      "name": "Rubber Plant",
      "scientificName": "Ficus elastica",
      "family": "Moraceae",
      "origin": "India",
      "lightRequirement": "Bright Indirect",
      "waterRequirement": "Weekly",
      "status": "Healthy",
      "imageUrl": "https://example.com/rubber.jpg",
      "careInstructions": [
        "Water when top inch is dry",
        "Bright, indirect sunlight",
        "Clean leaves with damp cloth",
        "Prune to control size"
      ],
      "gallery": [
        "https://example.com/rubber1.jpg",
        "https://example.com/rubber2.jpg"
      ]
    }
  ]
  ''';

  // Mock Categories Data
  static const String _categoriesJson = '''
  [
    {
      "id": "1",
      "name": "Indoor Plants",
      "iconName": "home",
      "plantCount": 45,
      "description": "Perfect plants for indoor environments"
    },
    {
      "id": "2",
      "name": "Outdoor Plants",
      "iconName": "park",
      "plantCount": 32,
      "description": "Hardy plants for outdoor gardens"
    },
    {
      "id": "3",
      "name": "Medicinal",
      "iconName": "healing",
      "plantCount": 28,
      "description": "Plants with healing properties"
    },
    {
      "id": "4",
      "name": "Decorative",
      "iconName": "auto_awesome",
      "plantCount": 38,
      "description": "Beautiful ornamental plants"
    }
  ]
  ''';

  // Mock Blog Posts Data
  static const String _blogsJson = '''
  [
    {
      "id": "1",
      "title": "Complete Guide to Indoor Plant Care",
      "excerpt": "Learn the essential tips for keeping your houseplants healthy and thriving all year round.",
      "content": "Indoor plants bring life and beauty to our homes, but caring for them properly requires understanding their basic needs. Light, water, nutrients, and proper temperature are the four pillars of successful plant parenting.\\n\\nLight requirements vary significantly between species. Some plants prefer bright, direct sunlight, while others thrive in low-light conditions. Understanding your plant's natural habitat helps determine the best placement in your home.\\n\\nWatering is perhaps the most critical aspect of plant care. Overwatering is one of the most common causes of plant death. The key is to understand each plant's specific water requirements and adjust based on seasonal changes.",
      "author": "Plant Expert",
      "readTime": "5 min read",
      "publishDate": "2 days ago",
      "imageUrl": "https://example.com/blog1.jpg",
      "tags": ["care", "indoor", "beginner"],
      "isFeatured": true
    },
    {
      "id": "2",
      "title": "Top 10 Air-Purifying Plants",
      "excerpt": "Discover the best plants that naturally clean the air in your home while adding beauty.",
      "content": "NASA's Clean Air Study identified several plants that effectively remove common household toxins from the air. These natural air purifiers not only improve air quality but also add aesthetic value to your living space.\\n\\nSnake plants, spider plants, and peace lilies are among the top performers for air purification. They're also relatively easy to care for, making them perfect for beginners.",
      "author": "Green Living Expert",
      "readTime": "3 min read",
      "publishDate": "1 week ago",
      "imageUrl": "https://example.com/blog2.jpg",
      "tags": ["air-purifying", "health", "indoor"],
      "isFeatured": false
    },
    {
      "id": "3",
      "title": "Watering Mistakes to Avoid",
      "excerpt": "Common watering errors that could be harming your plants and how to fix them.",
      "content": "Watering seems simple, but it's where most plant parents go wrong. Overwatering kills more houseplants than underwatering, yet many people continue to water on a strict schedule rather than checking soil moisture.\\n\\nThe finger test is your best friend - stick your finger 1-2 inches into the soil. If it's dry, it's time to water. If it's still moist, wait a few more days.",
      "author": "Plant Care Specialist",
      "readTime": "4 min read",
      "publishDate": "3 days ago",
      "imageUrl": "https://example.com/blog3.jpg",
      "tags": ["watering", "mistakes", "care"],
      "isFeatured": false
    },
    {
      "id": "4",
      "title": "Creating a Plant Paradise",
      "excerpt": "Transform your space into a green oasis with these expert design tips and plant combinations.",
      "content": "Creating a plant paradise in your home is about more than just buying plants - it's about creating a cohesive, thriving ecosystem that enhances your living space.\\n\\nStart with a focal point, like a large statement plant, then build around it with complementary species. Consider varying heights, textures, and colors to create visual interest.",
      "author": "Interior Plant Designer",
      "readTime": "6 min read",
      "publishDate": "5 days ago",
      "imageUrl": "https://example.com/blog4.jpg",
      "tags": ["design", "decoration", "styling"],
      "isFeatured": false
    },
    {
      "id": "5",
      "title": "Seasonal Plant Care Tips",
      "excerpt": "Adjust your plant care routine throughout the year for optimal growth and health.",
      "content": "Plants have seasonal needs just like we do. Understanding how to adjust your care routine throughout the year will keep your plants healthy and thriving.\\n\\nSpring is the time for repotting and fertilizing as plants enter their growing season. Summer requires more frequent watering and protection from intense heat. Fall is perfect for propagation, while winter calls for reduced watering and protection from cold drafts.",
      "author": "Seasonal Care Expert",
      "readTime": "4 min read",
      "publishDate": "1 week ago",
      "imageUrl": "https://example.com/blog5.jpg",
      "tags": ["seasonal", "care", "tips"],
      "isFeatured": false
    }
  ]
  ''';

  // API Methods
  static Future<List<Plant>> getMyPlants() async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_plantsJson);
    return jsonList.map((json) => Plant.fromJson(json)).toList();
  }

  static Future<List<Plant>> getTrendingPlants() async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_plantsJson);
    return jsonList.take(4).map((json) => Plant.fromJson(json)).toList();
  }

  static Future<List<PlantCategory>> getCategories() async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_categoriesJson);
    return jsonList.map((json) => PlantCategory.fromJson(json)).toList();
  }

  static Future<List<BlogPost>> getBlogPosts() async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_blogsJson);
    return jsonList.map((json) => BlogPost.fromJson(json)).toList();
  }

  static Future<BlogPost> getFeaturedBlog() async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_blogsJson);
    final featuredBlog = jsonList.firstWhere((blog) => blog['isFeatured'] == true);
    return BlogPost.fromJson(featuredBlog);
  }

  static Future<Plant> identifyPlant(String imagePath) async {
    await Future.delayed(Duration(seconds: 2)); // Simulate AI processing
    final List<dynamic> jsonList = json.decode(_plantsJson);
    // Return first plant as mock identification result
    return Plant.fromJson(jsonList.first);
  }

  static Future<List<Plant>> searchPlants(String query) async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_plantsJson);
    final allPlants = jsonList.map((json) => Plant.fromJson(json)).toList();
    
    if (query.isEmpty) return allPlants;
    
    return allPlants.where((plant) =>
      plant.name.toLowerCase().contains(query.toLowerCase()) ||
      plant.scientificName.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  static Future<List<Plant>> getSimilarPlants(String plantId) async {
    await Future.delayed(_mockDelay);
    final List<dynamic> jsonList = json.decode(_plantsJson);
    final allPlants = jsonList.map((json) => Plant.fromJson(json)).toList();
    
    // Return plants excluding the current one
    return allPlants.where((plant) => plant.id != plantId).take(4).toList();
  }
}