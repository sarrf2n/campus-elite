import 'package:campus_elite/widgets/barre_navigation.dart';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/barre_navigation.dart';

// (icône, titre, sous-titre, fond, bordure, route)
const services = [
  (Icons.local_library, "Bibliothèque", "Cours, TD & annales",
      Color(0xFFDCE6FA), Color(0xFF6F8FD6), "/bibliotheque"),
  (Icons.fact_check, "Mes Notes", "Notes & moyennes",
      Color(0xFFD8F3EA), Color(0xFF4FB38C), "/notes"),
  (Icons.campaign, "Annonces", "Infos officielles & dates",
      Color(0xFFFFE8CC), Color(0xFFE8963A), "/annonces"),
  (Icons.groups, "Communauté", "Échanges & entraide",
      Color(0xFFEBDDFA), Color(0xFF9B6FD0), "/communaute"),
  (Icons.home, "Logements", "Recherche & colocation",
      Color(0xFFD3F0F6), Color(0xFF3AA9BF), "/logements"),
  (Icons.shopping_bag, "Boutique", "Étudiants entrepreneurs",
      Color(0xFFFFD9DE), Color(0xFFE5626F), "/boutique"),
];

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  Widget _entete(BuildContext context) {
    return Container(
      color: bleuEsmt,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
          child: Column(
            children: [
              Row(
                children: [
                  Builder(
                    builder: (ctx) => IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () => Scaffold.of(ctx).openDrawer(),
                    ),
                  ),
                  const Text(
                    "ESMT",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      "ÉCOLE SUPÉRIEURE MULTINATIONALE\nDES TÉLÉCOMMUNICATIONS",
                      style: TextStyle(color: Colors.white70, fontSize: 8),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications_none,
                        color: Colors.white),
                    onPressed: () => Navigator.pushNamed(context, "/annonces"),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
              const Divider(color: Colors.white24, height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 18, color: Colors.white),
                    ),
                    SizedBox(width: 8),
                    Text("Bonjour, $prenomEtudiant",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                    Text("  •  $filiere",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rappel() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBD0),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF2C38A)),
      ),
      child: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Color(0xFFE8963A)),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              "Rappel: Paiement scolarité (Délai : 31 Jan.)",
              style: TextStyle(
                  color: Color(0xFF7A4A10), fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pastille(String texte, Color fond, Color encre) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(texte, style: TextStyle(fontSize: 11, color: encre)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      bottomNavigationBar: const BarreNavigation(),
      body: Column(
        children: [
          _entete(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _rappel(),
                const SizedBox(height: 20),
                const Text("Mes Services Étudiants",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 1.3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    for (final (icone, titre, sous, fond, bord, route)
                        in services)
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.pushNamed(context, route),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: fond,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: bord),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(icone, size: 32, color: bord),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(titre,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                  Text(sous,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Actualités du campus",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600)),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, "/annonces"),
                      child: const Text("Voir tout"),
                    ),
                  ],
                ),
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCE6FA),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.groups,
                              size: 36, color: bleuEsmt),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Conférence IA & 5G — Amphi A",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15)),
                              const SizedBox(height: 2),
                              const Text(
                                  "Aujourd'hui à 14h00 • Campus Dakar",
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.black54)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _pastille("Événement",
                                      const Color(0xFFDCE6FA), bleuEsmt),
                                  _pastille("5G", const Color(0xFFD8F3EA),
                                      const Color(0xFF2E8B6A)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}