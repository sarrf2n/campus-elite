import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

class Post {
  final String auteur, texte;
  int likes;
  bool aime;
  Post(this.auteur, this.texte, {this.likes = 0, this.aime = false});
}

class PageCommunaute extends StatefulWidget {
  const PageCommunaute({super.key});

  @override
  State<PageCommunaute> createState() => _PageCommunauteState();
}

class _PageCommunauteState extends State<PageCommunaute> {
  final posts = <Post>[
    Post("Awa", "Quelqu'un a le corrigé du TD de Java ?", likes: 4),
    Post("Moussa", "Groupe de révision réseaux demain à 16h.", likes: 7),
    Post("Fatou", "Je cherche un binôme pour le projet mobile.", likes: 2),
  ];

  void _publier() {
    final texte = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nouveau message"),
        content: TextField(
          controller: texte,
          maxLines: 3,
          decoration: const InputDecoration(hintText: "Écris ton message..."),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () {
              if (texte.text.trim().isEmpty) return;
              setState(() => posts.insert(0, Post("Moi", texte.text.trim())));
              Navigator.pop(context);
            },
            child: const Text("Publier"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CadrePage(
      titre: "Communauté",
      bouton: FloatingActionButton(
        backgroundColor: bleuEsmt,
        foregroundColor: Colors.white,
        onPressed: _publier,
        child: const Icon(Icons.edit),
      ),
      corps: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: posts.length,
        itemBuilder: (context, i) {
          final p = posts[i];
          return Card(
            color: Colors.white,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFEBDDFA),
                child: Text(p.auteur[0]),
              ),
              title: Text(p.auteur),
              subtitle: Text(p.texte),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("${p.likes}"),
                  IconButton(
                    icon: Icon(
                      p.aime ? Icons.favorite : Icons.favorite_border,
                      color: p.aime ? Colors.redAccent : null,
                    ),
                    onPressed: () => setState(() {
                      p.aime = !p.aime;
                      p.likes += p.aime ? 1 : -1;
                    }),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}