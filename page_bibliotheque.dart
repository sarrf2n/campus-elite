import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

class Doc {
  final String titre, type, matiere;
  const Doc(this.titre, this.type, this.matiere);
}

const docs = [
  Doc("Cours Java : Chapitre 1", "Cours", "Java"),
  Doc("TD Réseaux n°2", "TD", "Réseaux"),
  Doc("Devoir Web", "Devoirs", "Web"),
  Doc("Examen Systèmes 2025", "Examens", "Systèmes"),
  Doc("Cours Électronique", "Cours", "Électronique"),
  Doc("TD Java : POO", "TD", "Java"),
];

class PageBibliotheque extends StatefulWidget {
  const PageBibliotheque({super.key});

  @override
  State<PageBibliotheque> createState() => _PageBibliothequeState();
}

class _PageBibliothequeState extends State<PageBibliotheque> {
  String filtre = "Tous";
  static const types = ["Tous", "Cours", "TD", "Devoirs", "Examens"];

  IconData _icone(String type) {
    switch (type) {
      case "Cours":
        return Icons.menu_book;
      case "TD":
        return Icons.edit_note;
      case "Devoirs":
        return Icons.assignment;
      default:
        return Icons.quiz;
    }
  }

  @override
  Widget build(BuildContext context) {
    final liste =
        docs.where((d) => filtre == "Tous" || d.type == filtre).toList();

    return CadrePage(
      titre: "Bibliothèque",
      bouton: FloatingActionButton.extended(
        backgroundColor: bleuEsmt,
        foregroundColor: Colors.white,
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Partage de document : bientôt")),
        ),
        icon: const Icon(Icons.upload_file),
        label: const Text("Partager"),
      ),
      corps: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                for (final t in types)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(t),
                      selected: filtre == t,
                      onSelected: (_) => setState(() => filtre = t),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: liste.length,
              itemBuilder: (context, i) {
                final d = liste[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFDCE6FA),
                    child: Icon(_icone(d.type), color: bleuEsmt),
                  ),
                  title: Text(d.titre),
                  subtitle: Text("${d.type} • ${d.matiere}"),
                  trailing: const Icon(Icons.download),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Ouverture : ${d.titre}")),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}