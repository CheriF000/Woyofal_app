import 'package:flutter/material.dart';
import '../models/recharge.dart';

class FormulaireScreen extends StatefulWidget {
  const FormulaireScreen({super.key});

  @override
  State<FormulaireScreen> createState() => _FormulaireScreenState();
}

class _FormulaireScreenState extends State<FormulaireScreen> {
  final _formKey = GlobalKey<FormState>();
  final _menageController = TextEditingController();
  final _montantController = TextEditingController();
  final _kwhController = TextEditingController();
  TypeRecharge _typeSelectionne = TypeRecharge.standard;
  DateTime _dateSelectionnee = DateTime.now();
  Recharge? _rechargeExistante;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Recharge && _rechargeExistante == null) {
      _rechargeExistante = args;
      _menageController.text = args.menage;
      _montantController.text = args.montantFCFA.toString();
      _kwhController.text = args.kwhObtenus.toString();
      _typeSelectionne = args.type;
      _dateSelectionnee = args.date;
    }
  }

  void _choisirDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateSelectionnee,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dateSelectionnee = picked;
      });
    }
  }

  void _soumettre() {
    if (_formKey.currentState!.validate()) {
      final recharge = Recharge(
        id: _rechargeExistante?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        menage: _menageController.text.trim(),
        montantFCFA: int.parse(_montantController.text.trim()),
        kwhObtenus: double.parse(_kwhController.text.trim()),
        date: _dateSelectionnee,
        type: _typeSelectionne,
      );
      Navigator.pop(context, recharge);
    }
  }

  @override
  Widget build(BuildContext context) {
    final estModification = _rechargeExistante != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(estModification ? 'Modifier la recharge' : 'Nouvelle recharge'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _menageController,
                decoration: const InputDecoration(labelText: 'Nom du ménage'),
               validator: (v) => v == null || v.isEmpty ? 'Entrez le nom du ménage' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _montantController,
                decoration: const InputDecoration(labelText: 'Montant (FCFA)'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Entrez le montant en FCFA' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _kwhController,
                decoration: const InputDecoration(labelText: 'kWh obtenus'),
                keyboardType: TextInputType.number,
               validator: (v) => v == null || v.isEmpty ? 'Entrez les kWh obtenus' : null,
                ),
              const SizedBox(height: 12),
              const Text('Type de recharge'),
              Row(
                children: [
                  Radio<TypeRecharge>(
                    value: TypeRecharge.standard,
                    groupValue: _typeSelectionne,
                    onChanged: (v) => setState(() => _typeSelectionne = v!),
                  ),
                  const Text('Standard'),
                  const SizedBox(width: 16),
                  Radio<TypeRecharge>(
                    value: TypeRecharge.urgence,
                    groupValue: _typeSelectionne,
                    onChanged: (v) => setState(() => _typeSelectionne = v!),
                  ),
                  const Text('Urgence'),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.calendar_today, color: Color(0xFF1B5E20)),
                  const SizedBox(width: 8),
                  Text(
                    '${_dateSelectionnee.day}/${_dateSelectionnee.month}/${_dateSelectionnee.year}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: _choisirDate,
                    child: const Text('Changer la date'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _soumettre,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(estModification ? 'Modifier la recharge' : 'Enregistrer la recharge'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}