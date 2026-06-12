import 'package:flutter/material.dart';

class AproposScreen extends StatelessWidget {
  const AproposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À propos'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFF1B5E20),
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text(
              'Cherif Kane',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('ESMT — DAR26'),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            _lignInfo(Icons.bolt, 'Application', 'Suivi Woyofal — ODD 7'),
            _lignInfo(Icons.source, 'Source des données', 'Compteurs prépayés Senelec — Dakar'),
            _lignInfo(Icons.calendar_today, 'Date de collecte', 'Juin 2026'),
            _lignInfo(Icons.lightbulb, 'ODD', 'ODD 7 — Énergie propre et abordable'),
            _lignInfo(Icons.code, 'Code source', 'github.com/CheriF000/Woyofal_app'),
          ],
        ),
      ),
    );
  }

  Widget _lignInfo(IconData icone, String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icone, color: const Color(0xFF1B5E20)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(valeur, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}