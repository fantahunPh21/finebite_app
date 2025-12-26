import 'dart:io';

import 'package:dio/dio.dart';

import 'api_client.dart';

Future<String> uploadProfileImage(File file) async {
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(file.path),
  });

  final res = await ApiClient.instance.post<Map<String, dynamic>>(
    '/api/images/profile',
    data: formData,
    isMultipart: true,
  );

  final body = res.data ?? {};
  return body['imageUrl'] as String? ?? '';
}

Future<List<String>> uploadMealImages(int restaurantId, List<File> files) async {
  final formData = FormData();
  for (final file in files) {
    formData.files.add(
      MapEntry(
        'files',
        await MultipartFile.fromFile(file.path),
      ),
    );
  }

  final res = await ApiClient.instance.post<Map<String, dynamic>>(
    '/api/images/meals',
    data: formData,
    queryParameters: {'restaurantId': restaurantId},
    isMultipart: true,
  );

  final body = res.data ?? {};
  final urlsString = body['imageUrl'] as String? ?? '';
  if (urlsString.isEmpty) return [];
  return urlsString.split(',').map((s) => s.trim()).toList();
}

String resolveImageUrl(String relativePath) {
  // Backend returns paths like /api/images/profiles/uuid.jpg
  const base = 'http://localhost:8080';
  if (relativePath.startsWith('http')) return relativePath;
  return '$base$relativePath';
}


