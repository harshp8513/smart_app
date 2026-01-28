import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Create HTTP client with custom headers
  Future<http.Response> _getWithHeaders(Uri uri) async {
    return await http.get(
      uri,
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
        'Accept': 'application/json',
      },
    ).timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        throw Exception('Connection timeout. Please check your internet connection.');
      },
    );
  }

  Future<List<Post>> fetchPosts() async {
    try {
      final uri = Uri.parse('$baseUrl/posts');
      print('Fetching posts from: $uri');

      final response = await _getWithHeaders(uri);

      print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        List<dynamic> jsonData = json.decode(response.body);
        print('Successfully loaded ${jsonData.length} posts');
        return jsonData.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network settings.');
    } on FormatException {
      throw Exception('Invalid data format received from server.');
    } on http.ClientException {
      throw Exception('Network error. Please try again.');
    } catch (e) {
      print('Error fetching posts: $e');
      throw Exception('Failed to load posts: ${e.toString()}');
    }
  }

  Future<Post> fetchPostById(int id) async {
    try {
      final uri = Uri.parse('$baseUrl/posts/$id');
      print('Fetching post $id from: $uri');

      final response = await _getWithHeaders(uri);

      print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        print('Successfully loaded post $id');
        return Post.fromJson(json.decode(response.body));
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network settings.');
    } on FormatException {
      throw Exception('Invalid data format received from server.');
    } on http.ClientException {
      throw Exception('Network error. Please try again.');
    } catch (e) {
      print('Error fetching post: $e');
      throw Exception('Failed to load post: ${e.toString()}');
    }
  }
}