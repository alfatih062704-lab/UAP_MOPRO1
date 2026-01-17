import 'package:flutter/material.dart';
import 'edit_alamat_page.dart';
import 'change_password_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color primaryBrown = Color(0xFF7A3E1D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: primaryBrown,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pengaturan Akun',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE0E0E0),
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Geryy Osama',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            _infoRow('Bio', 'Atur Sekarang'),
            _infoRow('Jenis Kelamin', 'Laki-Laki'),
            _infoRow('Tanggal Lahir', '10 September 2005'),
            _infoRow('No Handphone', '+62 123 4567 8910'),
            _infoRow('Email', 'gerrycare@gmail.com'),
            _infoRow(
              'Alamat',
              'Kabupaten Bogor,\nKecamatan Bojong Gede jalan kp masjid',
            ),

            const SizedBox(height: 24),

            // ===== EDIT ALAMAT =====
            _menuItem(
              icon: Icons.location_on_outlined,
              title: 'Edit Alamat',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EditAlamatPage(),
                  ),
                );
              },
            ),

            // ===== UBAH PASSWORD =====
            _menuItem(
              icon: Icons.lock_outline,
              title: 'Ubah Password',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ChangePasswordPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
