import 'package:flutter/material.dart';
import '../models/recharge.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final recharge = ModalRoute.of(context)!.settings.arguments as Recharge;

    final totalKwh = recharge.kwhObtenus;
    final totalDepense = recharge.montantFCFA;
    final pourcentageJauge = (totalKwh / 100).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: Text(recharge.menage),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1B5E20),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Total dépensé',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  Text(
                    '$totalDepense FCFA',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Crédit kWh restant',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: pourcentageJauge,
              minHeight: 20,
              backgroundColor: Colors.grey[300],
              color: const Color(0xFF1B5E20),
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 4),
            Text('$totalKwh kWh / 100 kWh max'),
            const SizedBox(height: 24),

            const Text('Détails de la recharge',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _lignDetail('Montant', '$totalDepense FCFA'),
            _lignDetail('kWh obtenus', '$totalKwh kWh'),
            _lignDetail('Coût/kWh', '${recharge.coutParKwh.toStringAsFixed(1)} FCFA'),
            _lignDetail('Date', '${recharge.date.day}/${recharge.date.month}/${recharge.date.year}'),
            _lignDetail('Type', recharge.type == TypeRecharge.standard ? 'Standard' : 'Urgence'),
          ],
        ),
      ),
    );
  }

  Widget _lignDetail(String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(valeur, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}