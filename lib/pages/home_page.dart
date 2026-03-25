// lib/pages/home_page.dart
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF006B99), Colors.white],
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'Resumen Mensual',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Container(
                width: 300,
                height: 180,
                color: Colors.grey[300],
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Total gastado del mes',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 40),
              _buildMenuButton('Agregar gasto'),
              const SizedBox(height: 20),
              _buildMenuButton('Ver gasto'),
              const SizedBox(height: 20),
              _buildMenuButton('Presupuestos'),
              const SizedBox(height: 20),
              _buildMenuButton('Ingresos'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 30),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.money, size: 30),
            label: 'Gastos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.request_quote_outlined, size: 30),
            label: 'Ingresos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 30),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(String title) {
    return SizedBox(
      width: 250,
      height: 45,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[300],
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          elevation: 0,
        ),
        onPressed: () {},
        child: Text(
          title,
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),
    );
  }
}
