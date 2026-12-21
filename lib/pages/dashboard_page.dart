import 'package:material_ui/material_ui.dart';

import 'area_of_circle_page.dart';
import 'arithmetic_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Widget _featureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _open(context, page),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Row(
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const AreaOfCirclePage(),
      const ArithmeticPage(),
      const SimpleInterestPage(),
      const StudentDetailsPage(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),

      // Middle: 4 features, vertically
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _featureCard(
            context,
            'Area of Circle',
            Icons.circle_outlined,
            Colors.indigo,
            pages[0],
          ),
          _featureCard(
            context,
            'Arithmetic Operations',
            Icons.calculate,
            Colors.teal,
            pages[1],
          ),
          _featureCard(
            context,
            'Simple Interest',
            Icons.percent,
            Colors.orange,
            pages[2],
          ),
          _featureCard(
            context,
            'Student Details',
            Icons.school,
            Colors.pink,
            pages[3],
          ),
        ],
      ),

      // Bottom bar: same 4 pages
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFF5C242),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: (index) => _open(context, pages[index]),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Students'),
        ],
      ),
    );
  }
}
