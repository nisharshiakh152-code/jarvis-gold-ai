
import 'package:flutter/material.dart';

void main() {
  runApp(const JarvisApp());
}

class JarvisApp extends StatelessWidget {
  const JarvisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JARVIS GOLD AI',
      theme: ThemeData.dark(),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final balance = TextEditingController(text: '5000');
  final risk = TextEditingController(text: '0.25');
  final sl = TextEditingController(text: '3');

  double riskAmount = 0;
  double lotSize = 0;

  void calculate() {
    final b = double.tryParse(balance.text) ?? 0;
    final r = double.tryParse(risk.text) ?? 0;
    final s = double.tryParse(sl.text) ?? 0;

    if (b <= 0 || r <= 0 || r > 100 || s <= 0) {
      setState(() {
        riskAmount = 0;
        lotSize = 0;
      });
      return;
    }

    const contractSize = 100.0;
    final amount = b * r / 100;
    final rawLot = amount / (s * contractSize);

    setState(() {
      riskAmount = amount;
      lotSize = (rawLot * 100).floor() / 100;
    });
  }

  Widget field(String label, TextEditingController c) {
    return TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  @override
  void dispose() {
    balance.dispose();
    risk.dispose();
    sl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'JARVIS GOLD AI 🤖',
          style: TextStyle(color: Colors.amber),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'YOUR PERSONAL TRADING ASSISTANT',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.amber),
            ),
            const SizedBox(height: 25),
            const Text(
              'ACCOUNT BALANCE',
              textAlign: TextAlign.center,
            ),
            const Text(
              '\$5,000',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 35,
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'XAUUSD - GOLD',
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('BUY'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('SELL'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              'LOT SIZE CALCULATOR',
              style: TextStyle(
                fontSize: 20,
                color: Colors.amber,
              ),
            ),
            const SizedBox(height: 15),
            field('Balance in USD', balance),
            const SizedBox(height: 12),
            field('Risk Percentage', risk),
            const SizedBox(height: 12),
            field('Stop Loss Distance in Price', sl),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: calculate,
              child: const Text('CALCULATE LOT SIZE'),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Text('RISK AMOUNT'),
                    Text(
                      '\$${riskAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 25,
                        color: Colors.amber,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text('CALCULATED LOT SIZE'),
                    Text(
                      lotSize.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 32,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'AI SIGNAL ENGINE: NOT CONNECTED',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.orange),
            ),
            const SizedBox(height: 10),
            const Text(
              'Demo calculator only. Verify XAUUSD contract '
              'size and tick value with your broker before trading.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
