import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white), // Color del menú hamburguesa
        title: Row(
          children: const [
            Icon(Icons.star, color: Colors.yellow),
            SizedBox(width: 10),
            Text("Carl's Jr Isaac", style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.black),
              child: Text("Menú", style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(leading: Icon(Icons.home), title: Text("Inicio")),
            ListTile(leading: Icon(Icons.category), title: Text("Categorías")),
            ListTile(leading: Icon(Icons.contact_mail), title: Text("Contacto")),
            ListTile(leading: Icon(Icons.login), title: Text("Iniciar Sesión")),
            ListTile(leading: Icon(Icons.admin_panel_settings), title: Text("Admin")),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Imagen Principal (50% de la pantalla aprox)
            Container(
              height: MediaQuery.of(context).size.height * 0.5,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.network(
                'https://raw.githubusercontent.com/ikerserranoherrera/imagebes-para-flutter-6I-11-02-26/refs/heads/main/Act12aaa.webp',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Text("Espacio para imagen principal")),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20.0), // Más espacio alrededor del título
              child: Text("Categorías",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            ),
            
            // Widgets de Categorías con TAMAÑO AUMENTADO
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCategoryCard(context, "Hamburguesas",
                    "https://raw.githubusercontent.com/ikerserranoherrera/imagebes-para-flutter-6I-11-02-26/refs/heads/main/Act12burguer.png"),
                _buildCategoryCard(context, "Bebidas",
                    "https://raw.githubusercontent.com/ikerserranoherrera/imagebes-para-flutter-6I-11-02-26/refs/heads/main/Act12bebidas.png"),
              ],
            ),
            
            const SizedBox(height: 40), // Espacio extra antes del botón
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () => Navigator.pushNamed(context, '/categorias'),
              child: const Text("Ir a Hamburguesas", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 50,
        color: Colors.black,
        child: const Center(
            child: Text("© 2024 Carl's Jr Isaac - Todos los derechos reservados",
                style: TextStyle(color: Colors.white, fontSize: 12))),
      ),
    );
  }

  // MÉTODO EDITADO: Ajuste de tamaño de los widgets de categoría
  Widget _buildCategoryCard(BuildContext context, String title, String url) {
    return Column(
      children: [
        Container(
          width: 180, // Aumentado de 150 a 180
          height: 150, // Aumentado de 100 a 150
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15), // Bordes redondeados para estética
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => const Icon(Icons.fastfood, size: 50),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), // Texto más grande
      ],
    );
  }
}