import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

class Matiere {
  String nom;
  double note;
  double coef;
  Matiere(this.nom, this.note, this.coef);
}

class PageNotes extends StatefulWidget {
  const PageNotes({super.key});

  @override
  State<PageNotes> createState() => _PageNotesState();
}

class _PageNotesState extends State<PageNotes> {
  final List<Matiere> matieres = [
    Matiere("Java", 14, 3),
    Matiere("Réseaux", 12, 4),
    Matiere("Web", 16, 2),
  ];

  double get moyenne {
    final total = matieres.fold<double>(0, (s, m) => s + m.coef);
    if (total == 0) return 0;
    final points = matieres.fold<double>(0, (s, m) => s + m.note * m.coef);
    return points / total;
  }

  void _ajouter() {
    final nom = TextEditingController();
    final note = TextEditingController();
    final coef = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Ajouter une matière"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nom,
              decoration: const InputDecoration(labelText: "Matière"),
            ),
            TextField(
              controller: note,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Note (sur 20)"),
            ),
            TextField(
              controller: coef,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Coefficient"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () {
              final n = double.tryParse(note.text.replaceAll(",", "."));
              final c = double.tryParse(coef.text.replaceAll(",", "."));
              if (nom.text.trim().isEmpty ||
                  n == null ||
                  c == null ||
                  n < 0 ||
                  n > 20 ||
                  c <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Note entre 0 et 20, coefficient > 0"),
                  ),
                );
                return;
              }
              setState(() => matieres.add(Matiere(nom.text.trim(), n, c)));
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = moyenne;
    return CadrePage(
      titre: "Notes et moyennes",
      bouton: FloatingActionButton.extended(
        backgroundColor: bleuEsmt,
        foregroundColor: Colors.white,
        onPressed: _ajouter,
        icon: const Icon(Icons.add),
        label: const Text("Matière"),
      ),
      corps: Column(
        children: [
          Card(
            color: Colors.white,
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Moyenne générale",
                      style: TextStyle(fontSize: 18)),
                  Text(
                    "${m.toStringAsFixed(2)} / 20",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: m >= 10 ? Colors.green : Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: matieres.isEmpty
                ? const Center(child: Text("Aucune matière ajoutée"))
                : ListView.builder(
                    itemCount: matieres.length,
                    itemBuilder: (context, i) {
                      final x = matieres[i];
                      return Dismissible(
                        key: ObjectKey(x),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) =>
                            setState(() => matieres.remove(x)),
                        child: ListTile(
                          title: Text(x.nom),
                          subtitle: Text("Coefficient ${x.coef}"),
                          trailing: Text(
                            "${x.note} / 20",
                            style: const TextStyle(fontSize: 16),
                          ),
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