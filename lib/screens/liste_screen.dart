import 'package:flutter/material.dart';
import '../widgets/recharge_card.dart';
import '../models/recharge.dart';

class ListeScreen extends StatefulWidget {
  const ListeScreen({super.key});

  @override
  State<ListeScreen> createState() => _ListeScreenState();
}

class _ListeScreenState extends State<ListeScreen> {
  final List<Recharge> recharges = [
    Recharge(
      id: '1',
      menage: 'Famille Diop',
      montantFCFA: 5000,
      kwhObtenus: 18.5,
      date: DateTime(2026, 5, 10),
      type: TypeRecharge.standard,
    ),
    Recharge(
      id: '2',
      menage: 'Famille Ndiaye',
      montantFCFA: 3000,
      kwhObtenus: 11.0,
      date: DateTime(2026, 5, 15),
      type: TypeRecharge.urgence,
    ),
    Recharge(
      id: '3',
      menage: 'Famille Kane',
      montantFCFA: 10000,
      kwhObtenus: 37.2,
      date: DateTime(2026, 6, 1),
      type: TypeRecharge.standard,
    ),
  ];

  void supprimerRecharge(String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmer la suppression'),
        content: const Text('Voulez-vous vraiment supprimer cette recharge ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                recharges.removeWhere((r) => r.id == id);
              });
              Navigator.pop(ctx);
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Recharges Woyofal'),
  backgroundColor: const Color(0xFF1B5E20),
  foregroundColor: Colors.white,
  actions: [
  IconButton(
    icon: const Icon(Icons.sort),
    onPressed: () {
      setState(() {
        recharges.sort((a, b) => b.montantFCFA.compareTo(a.montantFCFA));
      });
    },
  ),
  IconButton(
    icon: const Icon(Icons.info_outline),
    onPressed: () => Navigator.pushNamed(context, '/apropos'),
  ),
],
),
      body: ListView.builder(
        itemCount: recharges.length,
        itemBuilder: (context, index) {
          final r = recharges[index];
          return RechargeCard(
            recharge: r,
            onTap: () => Navigator.pushNamed(context, '/detail', arguments: r),
            onModifier: () async {
              final modifiee = await Navigator.pushNamed(
                context,
                '/formulaire',
                arguments: r,
              );
              if (modifiee != null) {
                setState(() {
                  final index = recharges.indexWhere((x) => x.id == r.id);
                  recharges[index] = modifiee as Recharge;
                });
              }
            },
            onSupprimer: () => supprimerRecharge(r.id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouvelle = await Navigator.pushNamed(context, '/formulaire');
          if (nouvelle != null) {
            setState(() {
              recharges.add(nouvelle as Recharge);
            });
          }
        },
        backgroundColor: const Color(0xFF1B5E20),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}