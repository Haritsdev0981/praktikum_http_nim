import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum_http_nim/models/photo.dart';
import 'package:praktikum_http_nim/photo_detail_page.dart';

void main() {
  test('Photo.fromJson parses valid JSON correctly', () {
    final json = {
      'id': 10,
      'author': 'Paul Jarvis',
      'download_url': 'https://picsum.photos/id/10/2500/1667',
    };

    final photo = Photo.fromJson(json);

    expect(photo.id, '10');
    expect(photo.author, 'Paul Jarvis');
    expect(photo.downloadUrl, 'https://picsum.photos/id/10/2500/1667');
  });

  testWidgets('PhotoDetailPage displays author and photo ID', (tester) async {
    final photo = Photo(
      id: '10',
      author: 'Paul Jarvis',
      downloadUrl: 'https://picsum.photos/id/10/2500/1667',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: PhotoDetailPage(photo: photo),
      ),
    );

    expect(find.text('Detail Foto'), findsOneWidget);
    expect(find.text('Paul Jarvis'), findsOneWidget);
    expect(find.text('ID Foto: 10'), findsOneWidget);
  });
}
