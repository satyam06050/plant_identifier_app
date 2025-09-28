class BlogPost {
  final String id;
  final String title;
  final String excerpt;
  final String content;
  final String author;
  final String readTime;
  final String publishDate;
  final String imageUrl;
  final List<String> tags;
  final bool isFeatured;

  BlogPost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.author,
    required this.readTime,
    required this.publishDate,
    required this.imageUrl,
    required this.tags,
    this.isFeatured = false,
  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      excerpt: json['excerpt'] ?? '',
      content: json['content'] ?? '',
      author: json['author'] ?? '',
      readTime: json['readTime'] ?? '',
      publishDate: json['publishDate'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      isFeatured: json['isFeatured'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'excerpt': excerpt,
      'content': content,
      'author': author,
      'readTime': readTime,
      'publishDate': publishDate,
      'imageUrl': imageUrl,
      'tags': tags,
      'isFeatured': isFeatured,
    };
  }
}