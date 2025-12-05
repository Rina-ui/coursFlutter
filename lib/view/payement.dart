import 'package:flutter/material.dart';

class Payement extends StatefulWidget {
  const Payement({super.key});

  @override
  State<Payement> createState() => _PayementState();
}

class _PayementState extends State<Payement> {
  @override
  Widget build(BuildContext context) {

    final items = [
      {"text": "Envoi", "icon": Icons.transfer_within_a_station, "color": Colors.blue},
      {"text": "Retrait", "icon": Icons.fact_check, "color": Colors.green},
      {"text": "depot", "icon": Icons.money, "color": Colors.orange},
      {"text": "Annulation", "icon": Icons.cancel, "color": Colors.red},
      {"text": "Solde", "icon": Icons.monetization_on_rounded, "color": Colors.purple},
      {"text": "Historique", "icon": Icons.history, "color": Colors.pink},
    ];


    return Scaffold(
      body: SafeArea(
          child: Column(
            children: [
              Expanded(
                  child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: items.length,
                    itemBuilder: (context, index) {
                        final item = items[index];


                        return InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  TextEditingController amountController = TextEditingController();
                                  return AlertDialog(
                                    backgroundColor: const Color(0xFF1C1C1C),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                    title: const Row(
                                      children: [
                                        Icon(Icons.account_balance_wallet, color: Colors.amber, size: 24),
                                        SizedBox(width: 8),
                                        Text(
                                          'Recharge rapide',
                                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text(
                                          'Entrez le montant à recharger :',
                                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 12),
                                        ),
                                        const SizedBox(height: 16),

                                        /// Champ de texte pour saisir le montant
                                        TextField(
                                          controller: amountController,
                                          keyboardType: TextInputType.number,
                                          cursorColor: Colors.amber,
                                          style: const TextStyle(color: Colors.white),

                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: Colors.white12,
                                            hintText: "Ex: 2000",
                                            hintStyle: const TextStyle(color: Colors.white54, fontSize: 12),
                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: const BorderSide(color: Colors.amber),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: const BorderSide(color: Colors.orangeAccent),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Annuler', style: TextStyle(color: Colors.grey)),
                                      ),

                                      TextButton(
                                        onPressed: () {
                                          String input = amountController.text.trim();

                                          if (input.isEmpty) return;
                                          double? amount = double.tryParse(input);

                                          if (amount != null) {
                                            Navigator.pop(context);
                                            print("Montant saisi : $amount");
                                          }
                                        },
                                        child: const Text(
                                          'Valider',
                                          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );


                            },
                            child: Stack(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(item["icon"] as IconData?, size: 30, color: Colors.white),
                                      const SizedBox(height: 8),
                                      Text(
                                        item["text"] as String,
                                        style: const TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),

                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Icon(item["icon"] as IconData?, size: 30, color: Colors.white),
                                ),
                              ],
                            )
                        );

                    }

                  )
              )
            ],
          )
      ),
    );
  }
}
