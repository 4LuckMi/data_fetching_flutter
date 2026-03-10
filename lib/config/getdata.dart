import "dart:convert";

import "package:design_app/data/post.dart";
import "package:http/http.dart" as http;
import "package:flutter/foundation.dart";

Future<List<Post>> getData() async {
  try {
    debugPrint("Fetching data from API...");
    final response = await http.get(Uri.parse("https://dummyjson.com/posts"));
    debugPrint("Response status code: ${response.statusCode}");
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final List<dynamic> posts = jsonResponse['posts'];
      debugPrint("Data fetched successfully, ${posts.length} posts");
      return posts.map((data) => Post.fromJson(data)).toList();
    } else {
      debugPrint("HTTP Error: ${response.statusCode}");
      debugPrint("Response body: ${response.body}");
      throw Exception("Failed to load data: ${response.statusCode}");
    }
  } catch (e) {
    debugPrint("Network/Connection error: $e");
    rethrow;
  }
}
