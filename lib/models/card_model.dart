class CardModel {
  final int? id;
  final String cardName;
  final String suit;
  final String imageUrl;
  final int folderId;

  CardModel({
    this.id,
    required this.cardName,
    required this.suit,
    required this.imageUrl,
    required this.folderId,
  });

  factory CardModel.fromMap(Map<String, dynamic> json) => CardModel(
        id: json['id'],
        cardName: json['card_name'],
        suit: json['suit'],
        imageUrl: json['image_url'],
        folderId: json['folder_id'],
      );
}
