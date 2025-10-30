import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatelessWidget {
  final List<Map<String, dynamic>> checkInHistory;

  const AttendanceScreen({super.key, required this.checkInHistory});

  int getTotalCredits() {
    return 30; // You can adapt this per plan
  }

  @override
  Widget build(BuildContext context) {
    double usedCredits = 0;
    int totalCredits = getTotalCredits();

    for (var entry in checkInHistory) {
      usedCredits += entry['credits'] ?? 0;
    }

    double remainingCredits = (totalCredits - usedCredits).clamp(0, totalCredits).toDouble();
    double usedPercent = (usedCredits / totalCredits).clamp(0, 1.0);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Attendance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Credit summary
                _buildCreditSummary(totalCredits, usedCredits, remainingCredits, usedPercent),

                const SizedBox(height: 16),

                // Attendance list
                Expanded(
                  child: checkInHistory.isEmpty
                      ? const Center(
                          child: Text(
                            '📭 No attendance data yet.',
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                      : ListView.separated(
                          itemCount: checkInHistory.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final entry = checkInHistory[index];
                            final date = entry['date'] ?? '';
                            final gym = entry['gym'] ?? '';
                            final credit = (entry['credits'] ?? 0).toDouble();

                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF43cea2), Color(0xFF185a9d)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black45,
                                    blurRadius: 5,
                                    offset: Offset(2, 4),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              child: Row(
                                children: [
                                  const Icon(Icons.fitness_center, color: Colors.white, size: 28),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '$date - $gym',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Credits Deducted: $credit',
                                          style: const TextStyle(color: Colors.white70),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    'Left: ${(totalCredits - credit).toStringAsFixed(1)}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCreditSummary(
      int total, double used, double left, double usedPercent) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🧾 Credit Summary',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: usedPercent,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.lightGreenAccent),
            minHeight: 10,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _creditInfoTile('Total', total.toString()),
              _creditInfoTile('Used', used.toStringAsFixed(1)),
              _creditInfoTile('Left', left.toStringAsFixed(1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _creditInfoTile(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }
}