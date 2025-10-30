import 'package:flutter/material.dart';
import 'package:gym/attendance.dart';
import 'package:gym/workoutreport.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PlanDetailsScreen extends StatefulWidget {
  final String duration;
  final String price;
  final String branchName;

  const PlanDetailsScreen({
    super.key,
    required this.duration,
    required this.price,
    required this.branchName,
  });

  @override
  State<PlanDetailsScreen> createState() => _PlanDetailsScreenState();
}

class _PlanDetailsScreenState extends State<PlanDetailsScreen> {
  bool _showQr = false;
  double creditsUsed = 0;
  Map<String, String> checkedInGyms = {}; // gymName -> date
  List<Map<String, dynamic>> checkInHistory = [];

  int getCredits(String planDuration) {
    switch (planDuration) {
      case '1 Month':
        return 30;
      case '3 Months':
        return 152;
      case '6 Months':
        return 234;
      case '12 Months':
        return 425;
      default:
        return 0;
    }
  }

  DateTime getExpiryDate(String planDuration) {
    final now = DateTime.now();
    switch (planDuration) {
      case '1 Month':
        return DateTime(now.year, now.month + 1, now.day);
      case '3 Months':
        return DateTime(now.year, now.month + 3, now.day);
      case '6 Months':
        return DateTime(now.year, now.month + 6, now.day);
      case '12 Months':
        return DateTime(now.year, now.month + 12, now.day);
      default:
        return now;
    }
  }

  double getAvailableCredits() {
    return getCredits(widget.duration) - creditsUsed;
  }

  void checkInGym(String gymName) {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final checkedInGym1Today = checkedInGyms['Gym 1'] == today;
    final checkedInGym2Or3Today =
        (checkedInGyms['Gym 2'] == today) || (checkedInGyms['Gym 3'] == today);

    if (checkedInGyms[gymName] == today) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Already checked in today at $gymName.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    double deduction = 0;

    if (gymName == 'Gym 1') {
      deduction = 1.5;
      if (checkedInGym2Or3Today) deduction += 0.5;
    } else {
      if (checkedInGym1Today || checkedInGym2Or3Today) {
        deduction = 0;
      } else {
        deduction = 1.0;
      }
    }

    if (getAvailableCredits() < deduction) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not enough credits for check-in.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      creditsUsed += deduction;
      checkedInGyms[gymName] = today;

      checkInHistory.add({
        'date': today,
        'gym': gymName,
        'credits': deduction,
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Checked in at $gymName! Credits deducted: $deduction'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
 @override
Widget build(BuildContext context) {
  final screenHeight = MediaQuery.of(context).size.height;
  final screenWidth = MediaQuery.of(context).size.width;

  final expiryDate = getExpiryDate(widget.duration);
  final formattedExpiry = DateFormat('dd MMM yyyy').format(expiryDate);
  final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final qrData = '${widget.branchName}_${widget.duration}_$today';

  return Scaffold(
    body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.02),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '🎯 Plan Summary',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      _buildPlanCard(formattedExpiry),
                      SizedBox(height: screenHeight * 0.04),
                      _buildActionButtons(qrData, today),
                      if (_showQr) _buildQrCard(qrData, today),
                      SizedBox(height: screenHeight * 0.04),
                      _buildBottomButtons(),
                      SizedBox(height: screenHeight * 0.02),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

  Widget _buildPlanCard(String formattedExpiry) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoRow('🕓 Duration', widget.duration),
          const SizedBox(height: 8),
          _infoRow('💰 Price', widget.price),
          const SizedBox(height: 8),
          _infoRow('📍 Branch', widget.branchName),
          const SizedBox(height: 8),
          _infoRow('⏳ Expiry', formattedExpiry),
          const SizedBox(height: 8),
          _infoRow('⚡ Credits Left', getAvailableCredits().toStringAsFixed(1)),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(value, style: const TextStyle(color: Colors.white70), overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }

  Widget _buildActionButtons(String qrData, String today) {
    return Column(
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.qr_code),
          label: const Text('Show QR to Check-In'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.greenAccent,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {
            setState(() => _showQr = true);
          },
        ),
      ],
    );
  }

  Widget _buildQrCard(String qrData, String today) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white30),
          ),
          child: Column(
            children: [
              const Text("📸 Scan this at the Gym", style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 10),
              QrImageView(
                data: qrData,
                version: QrVersions.auto,
                size: 180,
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 10),
              Text("Valid for: $today", style: const TextStyle(color: Colors.white70)),
              const Divider(color: Colors.white30),
              const SizedBox(height: 10),
              ...['Gym 1', 'Gym 2', 'Gym 3'].map((gymName) {
                final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
                final checkedIn = checkedInGyms[gymName] == todayStr;
                return ListTile(
                  tileColor: Colors.white12,
                  title: Text(gymName, style: const TextStyle(color: Colors.white)),
                  trailing: checkedIn
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.fitness_center, color: Colors.white70),
                  onTap: () => checkInGym(gymName),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons() {
    return Column(
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.checklist),
          label: const Text('Check Attendance'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(50),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AttendanceScreen(checkInHistory: checkInHistory),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          icon: const Icon(Icons.bar_chart),
          label: const Text('Workout Report'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(50),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const WorkoutReportScreen(),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white54),
            minimumSize: const Size.fromHeight(50),
          ),
          child: const Text('⬅ Back to Plans'),
        ),
      ],
    );
  }
}