import 'package:flutter/material.dart';
import '../../../nucleo/ui/layout_futurista.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MarcoConSidebar(
      titulo: 'SALUMINA — Dashboard',
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Bienvenido(a)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
            SizedBox(height: 12),
            Text('Aquí verás KPIs, alertas y accesos rápidos.'),
          ],
        ),
      ),
    );
  }
}
