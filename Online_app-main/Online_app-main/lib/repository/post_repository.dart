import 'dart:convert';
import 'package:flutter/foundation.dart'; // for compute
import 'package:remote_demo/model/post.dart';
import 'package:http/http.dart' as http;

class PostRepository {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  /// Fetch posts from API
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));

    if (response.statusCode == 200) {
      // parse JSON in a background isolate to avoid UI blocking
      return compute(_parsePosts, response.body);
    } else {
      throw Exception("Failed to load posts");
    }
  }

  /// Helper function to parse JSON in background
  static List<Post> _parsePosts(String responseBody) {
    final List<dynamic> body = jsonDecode(responseBody);
    return body
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Create a new post
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse('$baseUrl/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode == 201) {
      return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception("Failed to create post");
    }
  }
}
