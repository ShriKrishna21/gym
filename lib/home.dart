import 'package:flutter/material.dart';
import 'package:gym/plandetail.dart';
// import 'package:gg/plandetailscvreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> plans = [
    {
      'duration': '1 Month',
      'price': '₹2300',
      'benefit': 'Full access to all equipment',
    },
    {
      'duration': '3 Months',
      'price': '₹5500',
      'benefit': ' 1 Month Free',
    },
    {
      'duration': '6 Months',
      'price': '₹8000',
      'benefit': 'Includes 2 Free Months',
    },
    {
      'duration': '12 Months',
      'price': '₹12000',
      'benefit': '2 Free Months + 1 PT Session',
    },
  ];

  final List<LinearGradient> cardGradients = [
    LinearGradient(colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)]),
    LinearGradient(colors: [Color(0xFFee9ca7), Color(0xFFffdde1)]),
    LinearGradient(colors: [Color(0xFF8360c3), Color(0xFF2ebf91)]),
    LinearGradient(colors: [Color(0xFF0f2027), Color(0xFF2c5364)]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0f2027),
              Color(0xFF203a43),
              Color(0xFF2c5364),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'Welcome to Gym Plans 💪',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: plans.length,
                  itemBuilder: (context, index) {
                    final plan = plans[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: cardGradients[index % cardGradients.length],
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plan['duration']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              plan['price']!,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              plan['benefit']!,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                               onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PlanDetailsScreen(
        duration: plan['duration']!,
        price: plan['price']!,
        branchName: "Downtown Branch", // You can make this dynamic too
      ),
    ),
  );
},

                                child: const Text('Choose Plan'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}