import 'package:flutter/material.dart';

// ---- Point d'entrée ----
void main() {
  runApp(const MonAppli());
}

// ---- MonAppli (inchangé) ----
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: pageAccueil(),
    );
  }
}

// ---- pageAccueil (MODIFIÉ) ----
class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      // ⚡ NOUVEAU : le body contient une COLONNE avec tous les widgets
      body: const Column(
        children: [
          // 1. Image principale
          Image(image: AssetImage('assets/images/magazineInfo.jpg')),
          // 2. Widget PartieTitre
          PartieTitre(),
          // 3. Widget PartieTexte
          PartieTexte(),
          // 4. Widget PartieIcone
          PartieIcone(),
          // 5. Widget PartieRubrique
          PartieRubrique(),
        ],
      ),
      // FloatingActionButton (inchangé)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tu as cliqué dessus'),
              backgroundColor: Colors.blueGrey,
            ),
          );
        },
        child: const Text('Click'),
      ),
    );
  }
}

// ==========================================
// 🆕 NOUVEAUX WIDGETS PERSONNALISÉS
// ==========================================

// ---- 1. PartieTitre ----
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Magazine Infos',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Votre source d\'actualités',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

// ---- 2. PartieTexte ----
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      width: double.infinity,
      child: const Text(
        'Bienvenue sur Magazine Infos, votre magazine numérique de référence. '
        'Découvrez chaque jour des articles exclusifs, des analyses approfondies '
        'et des reportages sur les sujets qui vous passionnent : actualité, culture, '
        'technologie, santé et bien plus encore.',
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

// ---- 3. PartieIcone ----
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildIconGroup(Icons.phone, 'TEL'),
          _buildIconGroup(Icons.email, 'MAIL'),
          _buildIconGroup(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }

  // Fonction privée pour créer un groupe icône + texte
  Widget _buildIconGroup(IconData icon, String label) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.pink,
          size: 30,
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            color: Colors.pink,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// ---- 4. PartieRubrique ----
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              'assets/images/presse.jpg',
              height: 100,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              'assets/images/mode.jpg',
              height: 100,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}