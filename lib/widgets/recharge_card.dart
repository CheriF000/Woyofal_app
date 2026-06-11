import 'package:flutter/material.dart';
import '../models/recharge.dart';

class RechargeCard extends StatelessWidget {
  final Recharge recharge;
  final VoidCallback onModifier;
  final VoidCallback onSupprimer;
  final VoidCallback onTap;

  const RechargeCard({
    super.key,
    required this.recharge,
    required this.onModifier,
    required this.onSupprimer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1B5E20),
          child: Text(
            recharge.menage[0].toUpperCase(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          recharge.menage,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('${recharge.montantFCFA} FCFA — ${recharge.kwhObtenus} kWh'),
    Text(
      '${recharge.date.day}/${recharge.date.month}/${recharge.date.year}',
      style: const TextStyle(color: Colors.grey, fontSize: 12),
    ),
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: recharge.type == TypeRecharge.standard
            ? Colors.green[100]
            : Colors.orange[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        recharge.type == TypeRecharge.standard ? 'Standard' : 'Urgence',
        style: TextStyle(
          fontSize: 11,
          color: recharge.type == TypeRecharge.standard
              ? Colors.green[800]
              : Colors.orange[800],
        ),
      ),
    ),
  ],
),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Color(0xFF1B5E20)),
              onPressed: onModifier,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onSupprimer,
            ),
          ],
        ),
      ),
    );
  }
}