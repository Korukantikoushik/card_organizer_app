import 'package:flutter/material.dart';
import '../models/folder.dart';
import '../repositories/card_repository.dart';
import '../models/card_model.dart';

class CardsScreen extends StatefulWidget {
  final Folder folder;

  const CardsScreen({required this.folder, Key? key}) : super(key: key);

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final repo = CardRepository();
  List<CardModel> cards = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCards();
  }

  Future<void> loadCards() async {
    cards = await repo.getCards(widget.folder.id!);
    setState(() => isLoading = false);
  }

  Future<void> confirmDelete(int id) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Card"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await repo.deleteCard(id);
              Navigator.pop(context);
              loadCards();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Card deleted")),
              );
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.folder.folderName)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      card.imageUrl,
                      width: 60,
                      height: 60,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image_not_supported),
                    ),
                    title: Text(card.cardName),
                    subtitle: Text(card.suit),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => confirmDelete(card.id!),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
