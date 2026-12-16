class Photo {
  final String id;
  final String author;
  final String downloadUrl;

  Photo({
    required this.id,
    required this.author,
    required this.downloadUrl,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      // id dari API bisa berupa string / angka
      id: json['id'].toString(),
      author: json['author'] as String,
      downloadUrl: json['download_url'] as String,
    );
  }
}
