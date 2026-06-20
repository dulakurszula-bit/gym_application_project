import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EkranProfilu extends StatelessWidget {
  const EkranProfilu({super.key});

  @override
  Widget build(BuildContext context) {
    // Pobieramy dane aktualnie zalogowanego użytkownika z Firebase
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      // Usunięte sztywne czarne tło - teraz jest domyślne, jasne
      appBar: AppBar(
        title: const Text("Profil Użytkownika"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Avatar dopasowany do jasnego motywu aplikacji
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[200], // Jasne tło koła
                    child: const Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.grey, // Standardowy kolor ikony
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.purple, // Fioletowy akcent (jak na pulpicie)
                      child: IconButton(
                        icon: const Icon(Icons.edit, size: 16, color: Colors.white),
                        onPressed: () {
                          // Zmiana avatara
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Email użytkownika (usunięty biały kolor, teraz dopasuje się do tła)
            Text(
              user?.email ?? "Nieznany użytkownik",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Status: Aktywny",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            
            const SizedBox(height: 40),
            const Divider(), // Standardowa, jasna kreska dzieląca
            const SizedBox(height: 20),

            // Kafelki z opcjami (jasne tło kontenerów, fioletowe ikony)
            _buildProfileOption(Icons.settings, "Ustawienia aplikacji"),
            _buildProfileOption(Icons.notifications, "Powiadomienia treningowe"),
            _buildProfileOption(Icons.security, "Prywatność i bezpieczeństwo"),
            
            const Spacer(),

            // Czerwony przycisk wylogowania
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  Navigator.of(context).pop(); 
                },
                icon: const Icon(Icons.logout),
                label: const Text("Wyloguj się", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Klasyczna czerwień zamiast ciemnego bordeaux
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // Pomocniczy widget zaktualizowany pod jasny styl aplikacji
  Widget _buildProfileOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.grey[100], // Bardzo delikatne, jasnoszare tło dla wyróżnienia kafelka
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.purple), // Fioletowy kolor ikonek z reszty aplikacji
        title: Text(title, style: const TextStyle(color: Colors.black87)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}