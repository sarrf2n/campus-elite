import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

const produits = [
  (Icons.cake, "Gâteaux maison", "2 500 FCFA", "Awa"),
  (Icons.checkroom, "T-shirts brodés", "5 000 FCFA", "Moussa"),
  (Icons.print, "Impression de TD", "100 FCFA / page", "Fatou"),
  (Icons.spa, "Huiles parfumées", "3 000 FCFA", "F2N"),
];

class PageBoutique extends StatelessWidget {
  const PageBoutique({super.key});

  @override
  Widget build(BuildContext context) {
    return CadrePage(
      titre: "Boutique",
      corps: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        padding: const EdgeInsets.all(12),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          for (final (icone, nom, prix, vendeur) in produits)
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icone, size: 52, color: const Color(0xFFE5626F)),
                    const SizedBox(height: 8),
                    Text(nom,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(prix),
                    Text("par $vendeur", style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 8),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: bleuEsmt),
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("$nom ajouté au panier")),
                      ),
                      child: const Text("Ajouter"),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}