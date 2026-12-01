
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
jarvis-gold-ai/
│
├── lib/
│   ├── main.dart
│   ├── dashboard.dart
│   ├── api_service.dart
│   ├── voice_assistant.dart
│   └── trading_settings.dart
│
├── backend/
│   ├── main.py
│   ├── trading_engine.py
│   ├── risk_manager.py
│   └── requirements.txt
│
├── mt5/
│   └── JarvisGoldEA.mq5
│
└── .github/
    └── workflows/
        └── build.yml
  
import 'package:flutter/material.dart';

void main() {
  runApp(const JarvisGoldAI());
}

class JarvisGoldAI extends StatelessWidget {
  const JarvisGoldAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JARVIS GOLD AI V2',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090B10),
        colorScheme: const ColorScheme.dark(
          primary: Colors.amber,
        ),
      ),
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
  final stopLoss = TextEditingController(text: '3');
  final takeProfit = TextEditingController(text: '6');
  final contract = TextEditingController(text: '100');

  String signal = 'WAIT';
  String market = 'Demo data only';
  String status = 'CLOUD NOT CONNECTED';
  double riskAmount = 12.50;
  double estimatedLot = 0;
  bool automatic = false;

  void calculateRisk() {
    final b = double.tryParse(balance.text) ?? 0;
    final r = double.tryParse(risk.text) ?? 0;
    final sl = double.tryParse(stopLoss.text) ?? 0;
    final cs = double.tryParse(contract.text) ?? 0;

    if (b <= 0 || r <= 0 || r > 1 || sl <= 0 || cs <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please check your risk settings'),
        ),
      );
      return;
    }

    setState(() {
      riskAmount = b * r / 100;
      estimatedLot = riskAmount / (sl * cs);
      estimatedLot = (estimatedLot * 100).floor() / 100;
    });
  }

  Widget panel(String title, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF171B24),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
            style: const TextStyle(
              color: Colors.amber,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget field(String title, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: title,
          border: const OutlineInputBorder(),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white24),
          ),
        ),
      ),
    );
  }

  Widget valueRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          Text(value, style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          )),
        ],
      ),
    );
  }

  @override
  void dispose() {
    balance.dispose();
    risk.dispose();
    stopLoss.dispose();
    takeProfit.dispose();
    contract.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF171B24),
        title: const Text(
          'JARVIS GOLD AI',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            panel(
              '🤖 JARVIS SYSTEM STATUS',
              Column(
                children: [
                  valueRow('Version', 'V2.0'),
                  valueRow('Trading Mode', 'DEMO ONLY'),
                  valueRow('Cloud Server', status),
                  valueRow('Market Data', market),
                ],
              ),
            ),

            panel(
              '🥇 XAUUSD GOLD',
              Column(
                children: [
                  const Icon(
                    Icons.show_chart,
                    color: Colors.amber,
                    size: 55,
                  ),
                  const Text(
                    'XAUUSD',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Live price not connected',
                    style: TextStyle(color: Colors.orange),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'WAIT',
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'No verified trading signal',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),

            panel(
              '⚙️ AUTOMATIC TRADING',
              Column(
                children: [
                  SwitchListTile(
                    title: const Text('Enable Auto Trading'),
                    subtitle: const Text(
                      'Unavailable until cloud and MT5 are connected',
                    ),
                    value: automatic,
                    activeColor: Colors.amber,
                    onChanged: (value) {
                      setState(() {
                        automatic = false;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Auto trading is disabled. '
                            'Connect and test the MT5 system first.',
                          ),
                        ),
                      );
                    },
                  ),
                  const Text(
                    'ORDER EXECUTION: DISABLED',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ],
              ),
            ),

            panel(
              '📊 RISK MANAGEMENT',
              Column(
                children: [
                  field('Account Balance USD', balance),
                  field('Risk Percentage (maximum 1%)', risk),
                  field('Stop Loss Price Distance', stopLoss),
                  field('Take Profit Price Distance', takeProfit),
                  field('Verified Contract Size (oz per lot)', contract),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: calculateRisk,
                      child: const Text('CALCULATE RISK'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  valueRow(
                    'Risk Amount',
                    '\$${riskAmount.toStringAsFixed(2)}',
                  ),
                  valueRow(
                    'Estimated Lot',
                    estimatedLot.toStringAsFixed(2),
                  ),
                  const Text(
                    'Estimate only. Verify broker tick value, '
                    'tick size and contract specifications.',
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            panel(
              '🔔 TRADING ALERTS',
              const Column(
                children: [
                  Text('No alerts available'),
                  SizedBox(height: 8),
                  Text(
                    'Cloud notifications are not connected yet.',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),

            panel(
              '🎙️ JARVIS VOICE',
              const Column(
                children: [
                  Icon(
                    Icons.mic,
                    color: Colors.amber,
                    size: 45,
                  ),
                  Text('Voice Assistant - Coming Soon'),
                  Text(
                    'Hindi voice control will be added next.',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'JARVIS GOLD AI V2 | DEMO INTERFACE\n'
                'No live market feed or real orders are connected.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
