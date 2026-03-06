class Imagemodel {
  final String? id;
  final String? author;
  final String? width;
  final String? height;

  String? download_url;
  Imagemodel({
    required this.author,
    this.height,

    required this.download_url,
    this.width,
    this.id,
  });
  factory Imagemodel.formJson(Map<String, dynamic> json) {
    return Imagemodel(
      id: json['id'],
      author: json['author'],
      download_url: json['download_url'],
    );
  }
}
