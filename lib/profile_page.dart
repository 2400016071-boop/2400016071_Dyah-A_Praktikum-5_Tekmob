import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF2FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200, // 🔽 diperkecil
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 45, // 🔽 diperkecil
                    backgroundImage: AssetImage("assets/images/profil.jpg"),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Dyah Amarruli",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22, // 🔽 diperkecil
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Sistem Informasi",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14, // 🔽 diperkecil
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14), // 🔽 diperkecil
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.person,
                              color: Color(0xff2563EB),
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Tentang Saya",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Mahasiswa Sistem Informasi yang sedang belajar Flutter dan pengembangan aplikasi mobile.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: infoCard(Icons.school, "Status", "Mahasiswa"),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: infoCard(Icons.code, "Skill", "Flutter")),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14), // 🔽 diperkecil
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xff2563EB), Color(0xff3B82F6)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.favorite, color: Colors.white, size: 28),
                        SizedBox(height: 8),
                        Text(
                          "Flutter Developer Beginner",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16, // 🔽 diperkecil
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget infoCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(14), // 🔽 diperkecil
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xff2563EB), size: 26), // 🔽
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
