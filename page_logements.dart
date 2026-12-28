import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

const logements = [
  ("Chambre meublée", "Ouakam", "35 000 FCFA / mois", "Proche de l'école, eau et électricité incluses"),
  ("Studio", "Mermoz", "60 000 FCFA / mois", "Climatisé, cuisine équipée"),
  ("Colocation (2 places)", "Yoff", "25 000 FCFA / mois par personne", "Maison partagée, wifi"),
  ("Chambre simple", "Parcelles Assainies", "30 000 FCFA / mois", "Quartier calme, transport proche"),
];

class PageLogements extends StatelessWidget {
  const PageLogements({super.key});

  @override
  Widget build(BuildContext context) {
    return CadrePage(
      titre: "Logements",
      corps: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final (titre, quartier, prix, details) in logements)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFD3F0F6),
                  child: Icon(Icons.home_work, color: Color(0xFF3AA9BF)),
                ),
                title: Text(titre,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("$quartier\n$details"),
                isThreeLine: true,
                trailing: SizedBox(
                  width: 90,
                  child: Text(prix,
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: bleuEsmt)),
                ),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Contacter le propriétaire : $titre")),
                ),
              ),
            ),
        ],
      ),
    );
  }
}