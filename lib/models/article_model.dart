class ArticleModel {
  String? author;
  String? title;
  String? disc;
  String? publishAt;
  String? image;

  ArticleModel({
    this.title,
    this.image,
    this.author,
    this.disc,
    this.publishAt,
  });

  ///named constructor
  ArticleModel.fromJson(Map<String, dynamic> jsonData) {
    title = jsonData['title'];
    author = jsonData['author'];
    disc = jsonData['description'];
    image = jsonData['urlToImage'];
    publishAt = jsonData['publishedAt'];
  }
}
