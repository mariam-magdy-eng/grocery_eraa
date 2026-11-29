import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: InfoSection(
                  name: 'Afsar Hossen',
                  email: 'Imshuvo97@gmail.com',
                  avatarAsset: 'assets/per.png',
                ),
              ),
              const SizedBox(height: 24),
              const Divider(height: 1, thickness: 1, color: Color(0xFFE2E2E2)),

              AccountItemTile(
                icon: Icons.shopping_bag_outlined,
                title: 'Orders',
                onTap: () {},
              ),

              AccountItemTile(
                icon: Icons.badge_outlined,
                title: 'My Details',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.location_on_outlined,
                title: 'Delivery Address',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.credit_card,
                title: 'Payment Methods',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.confirmation_number_outlined,
                title: 'Promo Card',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.notifications_none,
                title: 'Notifecations',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.help_outline,
                title: 'Help',
                onTap: () {},
              ),
              AccountItemTile(
                icon: Icons.info_outline,
                title: 'About',
                onTap: () {},
              ),

              const SizedBox(height: 28),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 64,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xFFF2F3F2),
                      foregroundColor: const Color(0xFF53B175),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: const [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Icon(Icons.logout, size: 20),
                          ),
                        ),
                        Text(
                          'Log Out',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoSection extends StatelessWidget {
  const InfoSection({
    super.key,
    required this.name,
    required this.email,
    required this.avatarAsset,
    this.onEditTap,
  });

  final String name;
  final String email;
  final String avatarAsset;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(27),
          child: Image.asset(
            avatarAsset,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF181725),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: onEditTap,
                    child: const Icon(
                      Icons.edit,
                      size: 18,
                      color: Color(0xFF53B175),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF7C7C7C),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AccountItemTile extends StatelessWidget {
  const AccountItemTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 4,
          ),
          leading: Icon(icon, color: const Color(0xFF181725), size: 22),
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF181725),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: Color(0xFF181725),
            size: 22,
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Color(0xFFE2E2E2)),
      ],
    );
  }
}
