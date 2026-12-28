import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

const annonces = [
  (Icons.payments_outlined, "Rappel de paiement",
      "Les frais de scolarité du semestre sont à régler avant le 31 janvier.", "Important"),
  (Icons.event_outlined, "Dates des examens",
      "Le calendrier des examens est disponible à l'administration.", "Examens"),
  (Icons.campaign_outlined, "Note de service",
      "Mise à jour de l'emploi du temps pour toutes les classes.", "Administration"),
  (Icons.school_outlined, "Remise des bulletins",
      "Les bulletins seront remis après la période d'examens.", "Scolarité"),
];

class PageAnnonces extends StatelessWidget {
  const PageAnnonces({super.key});

  @override
  Widget build(BuildContext context) {
    return CadrePage(
      titre: "Annonces",
      corps: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final (icone, titre, texte, tag) in annonces)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: Icon(icone, size: 32, color: bleuEsmt),
                title: Text(titre,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(texte),
                ),
                trailing: Chip(label: Text(tag)),
              ),
            ),
        ],
      ),
    );
  }
}