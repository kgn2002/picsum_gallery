class Photo {
  final String id;
  final String author;
  final int width;
  final int height;
  final String url;
  final String downloadUrl;

  const Photo({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
    required this.url,
    required this.downloadUrl,
  });

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
        id: json['id'].toString(),
        author: json['author'] as String? ?? 'Unknown',
        width: json['width'] as int? ?? 0,
        height: json['height'] as int? ?? 0,
        url: json['url'] as String? ?? '',
        downloadUrl: json['download_url'] as String? ?? '',
      );

  /// Resized image URL. The original files are several MB, so lists and
  /// detail views request smaller versions from Picsum.
  String resized(int w, int h) => 'https://picsum.photos/id/$id/$w/$h';
}
