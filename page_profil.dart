import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return CadrePage(
      titre: "Mon profil",
      corps: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: bleuEsmt,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              prenomEtudiant,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.school, color: bleuEsmt),
                  title: Text("École"),
                  subtitle: Text("ESMT"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.engineering, color: bleuEsmt),
                  title: Text("Filière"),
                  subtitle: Text(filiere),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}