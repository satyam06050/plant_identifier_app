import 'package:get/get.dart';
import '../models/blog_model.dart';
import '../services/mock_api_service.dart';

class BlogsController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<BlogPost> blogPosts = <BlogPost>[].obs;
  final Rx<BlogPost?> featuredBlog = Rx<BlogPost?>(null);
  final RxList<String> categories = <String>[
    'All',
    'Care Tips',
    'Indoor',
    'Outdoor',
    'Design',
  ].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxList<String> bookmarkedBlogs = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBlogData();
  }

  Future<void> loadBlogData() async {
    try {
      isLoading.value = true;
      final blogs = await MockApiService.getBlogPosts();
      final featured = await MockApiService.getFeaturedBlog();
      
      blogPosts.assignAll(blogs);
      featuredBlog.value = featured;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load blog posts');
    } finally {
      isLoading.value = false;
    }
  }

  List<BlogPost> get filteredBlogs {
    if (selectedCategory.value == 'All') {
      return blogPosts.where((blog) => !blog.isFeatured).toList();
    }
    
    return blogPosts.where((blog) => 
      !blog.isFeatured && 
      blog.tags.any((tag) => tag.toLowerCase().contains(selectedCategory.value.toLowerCase()))
    ).toList();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void toggleBookmark(String blogId) {
    if (bookmarkedBlogs.contains(blogId)) {
      bookmarkedBlogs.remove(blogId);
      Get.snackbar('Removed', 'Blog removed from bookmarks');
    } else {
      bookmarkedBlogs.add(blogId);
      Get.snackbar('Bookmarked', 'Blog saved to bookmarks');
    }
  }

  bool isBookmarked(String blogId) {
    return bookmarkedBlogs.contains(blogId);
  }

  void shareBlog(BlogPost blog) {
    Get.snackbar('Share', 'Sharing "${blog.title}"...');
  }

  Future<void> refreshBlogs() async {
    await loadBlogData();
  }

  BlogPost? getBlogById(String id) {
    try {
      return blogPosts.firstWhere((blog) => blog.id == id);
    } catch (e) {
      return null;
    }
  }
}