import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:fl_chart/fl_chart.dart';
import '../models/post_model.dart';

final postProvider = FutureProvider<List<BarChartGroupData>>((ref) async {
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    final posts = jsonList.map((json) => PostModel.fromJson(json)).toList();

    // Group total sum of post body lengths by userId
    final Map<int, int> lengthByUser = {};
    for (var post in posts) {
      lengthByUser[post.userId] = (lengthByUser[post.userId] ?? 0) + post.body.length;
    }

    // Convert to BarChartGroupData for fl_chart
    final List<BarChartGroupData> chartData = [];
    lengthByUser.forEach((userId, count) {
      chartData.add(
        BarChartGroupData(
          x: userId,
          barRods: [
            BarChartRodData(
              toY: count.toDouble(),
              width: 16,
              color: Colors.deepPurpleAccent,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ],
        ),
      );
    });

    return chartData;
  } else {
    throw Exception('Failed to load posts (Status: ${response.statusCode})');
  }
});
