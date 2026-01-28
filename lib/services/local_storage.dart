import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';

class LocalStorage {
  static const String favoritesKey = 'favorites';
  static const String userKey = 'user_data';

  // Save favorite post
  Future<void> saveFavorite(Post post) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(favoritesKey) ?? [];
    
    String postJson = json.encode(post.toJson());
    
    if (!favorites.contains(postJson)) {
      favorites.add(postJson);
      await prefs.setStringList(favoritesKey, favorites);
    }
  }

  // Get all favorites
  Future<List<Post>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(favoritesKey) ?? [];
    
    return favorites.map((item) {
      Map<String, dynamic> jsonData = json.decode(item);
      return Post.fromJson(jsonData);
    }).toList();
  }

  // Remove favorite
  Future<void> removeFavorite(int postId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(favoritesKey) ?? [];
    
    favorites.removeWhere((item) {
      Map<String, dynamic> jsonData = json.decode(item);
      return jsonData['id'] == postId;
    });
    
    await prefs.setStringList(favoritesKey, favorites);
  }

  // Check if post is favorite
  Future<bool> isFavorite(int postId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(favoritesKey) ?? [];
    
    return favorites.any((item) {
      Map<String, dynamic> jsonData = json.decode(item);
      return jsonData['id'] == postId;
    });
  }

  // Clear all favorites
  Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(favoritesKey);
  }

  // Save user data
  Future<void> saveUserData(String username, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    await prefs.setString('email', email);
  }

  // Get user data
  Future<Map<String, String?>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'username': prefs.getString('username'),
      'email': prefs.getString('email'),
    };
  }

  // Clear user data
  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('email');
  }
}
