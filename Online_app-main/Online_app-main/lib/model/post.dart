class Post {
  final int? id;
  final int userId;
  final String title;
  final String body;

  // Constructor
  Post({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  // Convert JSON to Post object
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json["id"] as int?, // explicit type cast
      userId: json["userId"] as int,
      title: json["title"] as String,
      body: json["body"] as String,
    );
  }

  // Convert Post object to JSON (for sending to API)
  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "title": title,
      "body": body,
      // id is omitted because API usually generates it
    };
  }
}
