import 'package:flutter/material.dart';
import 'home_page.dart';
import 'medication_reminders_page.dart';
import 'exams_consult_page.dart';
import 'check_in_page.dart';
import 'health_evolution_page.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  int _currentIndex = 0;

  void _goTo(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(onOpenSection: _goTo),
      const MedicationRemindersPage(),
      const ExamsConsultPage(),
      const CheckInPage(),
      const HealthEvolutionPage(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _goTo,
        height: 68,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Remédios'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Consultas'),
          NavigationDestination(icon: Icon(Icons.mood), label: 'Check-in'),
          NavigationDestination(icon: Icon(Icons.show_chart), label: 'Evolução'),
        ],
      ),
    );
  }
}
