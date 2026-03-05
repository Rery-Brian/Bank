import 'package:flutter/material.dart';
import 'package:myapp/pages/ScanScreen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance App',
      home: AppScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      bottomNavigationBar: BottomNavigation(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(24),
                      ),
                    ),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        BalanceCard(),
                        SizedBox(height: 16),
                        UserCards(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        RecentTransfers(),
                        SizedBox(height: 16),
                        RecentPayments(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BalanceCard extends StatefulWidget {
  @override
  _BalanceCardState createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Balance", style: TextStyle(color: Colors.grey, fontSize: 12)),
            Row(
              children: [
                Text(
                  isVisible ? "\$ 18,654.33" : "\$ ••••••",
                  style: TextStyle(fontSize: 26, color: Colors.blue[700], fontWeight: FontWeight.w500),
                ),
                IconButton(
                  icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      isVisible = !isVisible;
                    });
                  },
                ),
              ],
            )
          ],
        ),
       GestureDetector(
  onTap: () {
    print('Foto profil diklik');
    // Navigasi ke halaman profil bisa ditambahkan di sini
  },
  child: Stack(
    children: [
      CircleAvatar(
        backgroundImage: NetworkImage("https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100"),
        radius: 24,
      ),
      Positioned(
        top: 0,
        right: 0,
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        ),
      ),
    ],
  ),
),
      ],
    );
  }
}


class UserCards extends StatefulWidget {
  @override
  _UserCardsState createState() => _UserCardsState();
}

class _UserCardsState extends State<UserCards> {
  final supabase = Supabase.instance.client;
  List<dynamic> cards = [];

  @override
  void initState() {
    super.initState();
    fetchCards();
  }

  Future<void> fetchCards() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    final response = await supabase
        .from('card')
        .select()
        .eq('id_pengguna', user.id);

    setState(() {
      cards = response;
    });
  }

  Widget buildCard(Map<String, dynamic> cardData) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [Colors.blue[500]!, Colors.blue[800]!]),
      ),
      height: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CircleAvatar(radius: 4, backgroundColor: Colors.white.withOpacity(0.3)),
              )),
            ),
          ),
          SizedBox(height: 16),
          Container(width: 48, height: 32, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8))),
          Spacer(),
          Text(
            cardData['no_card'] ?? 'XXXX XXXX XXXX XXXX',
            style: TextStyle(color: Colors.white, letterSpacing: 2, fontSize: 16),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Card Holder", style: TextStyle(color: Colors.white70, fontSize: 10)),
                  Text(cardData['nama'] ?? '-', style: TextStyle(color: Colors.white)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Valid Thru", style: TextStyle(color: Colors.white70, fontSize: 10)),
                  Text(cardData['tanggal_aktif']?.toString().substring(0, 10) ?? 'N/A', style: TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

 @override
Widget build(BuildContext context) {
  return ListView(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    padding: EdgeInsets.symmetric(vertical: 16),
    children: cards.map((card) => buildCard(card)).toList(),
  );
}

}

class RecentTransfers extends StatelessWidget {
  final List<Map<String, String>> users = [
    {"name": "John", "avatar": "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100"},
    {"name": "Sarah", "avatar": "https://images.unsplash.com/photo-1494790108755-2616b739ce9d?w=100"},
    {"name": "Mike", "avatar": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100"},
    {"name": "Emma", "avatar": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100"},
    {"name": "Alex", "avatar": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100"},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Recent Transfer", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        SizedBox(height: 8),
        Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[200],
              child: Icon(Icons.add, color: Colors.grey),
            ),
            SizedBox(width: 8),
            ...users.map((user) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(user['avatar']!),
              ),
            )),
          ],
        ),
      ],
    );
  }
}

class RecentPayments extends StatelessWidget {
  final List<Map<String, dynamic>> payments = [
    {"type": "Amazon Payment", "date": "Jan 17, 2022", "amount": -50.0, "icon": "🛒", "color": Colors.orange[100]},
    {"type": "Receive Payment", "date": "Jan 19, 2022", "amount": 380.0, "icon": "↙", "color": Colors.blue[100]},
    {"type": "Paypal Payment", "date": "Jan 12, 2022", "amount": 250.0, "icon": "🅿", "color": Colors.blue[100]},
    {"type": "Amazon Payment", "date": "Jan 10, 2022", "amount": -85.0, "icon": "🛒", "color": Colors.orange[100]},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Recent Payment", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            TextButton(onPressed: () {}, child: Text("See all", style: TextStyle(color: Colors.blue))),
          ],
        ),
        Column(
          children: payments.map((p) {
            final bool isPositive = p['amount'] > 0;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: p['color'],
                child: Text(p['icon']),
              ),
              title: Text(p['type']),
              subtitle: Text(p['date'], style: TextStyle(fontSize: 12)),
              trailing: Text(
                "${isPositive ? "+" : ""}\$${(p['amount'] as double).abs().toStringAsFixed(1)}",
                style: TextStyle(color: isPositive ? Colors.green : Colors.black),
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}

class BottomNavigation extends StatefulWidget {
  final Function(int)? onTap;
  final int currentIndex;

  BottomNavigation({this.onTap, this.currentIndex = 0});

  @override
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  late int selectedIndex;

  final List<IconData> icons = [
    Icons.home,
    Icons.bar_chart,
    Icons.qr_code_scanner,
    Icons.credit_card,
    Icons.settings,
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: selectedIndex,
      onTap: (i) {
  setState(() {
    selectedIndex = i;
  });

  if (widget.onTap != null) widget.onTap!(i);

  // Navigasi khusus jika tombol "Scan" diklik
  if (i == 2) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ScanScreen()),
    );
  }
},

      items: List.generate(icons.length, (i) {
        bool isActive = i == selectedIndex;
        return BottomNavigationBarItem(
          icon: Container(
            padding: EdgeInsets.all(6),
            decoration: isActive
                ? BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  )
                : null,
            child: Icon(
              icons[i],
              color: isActive ? Colors.white : Colors.grey,
            ),
          ),
          label: "",
        );
      }),
    );
  }
}
