import 'package:flutter/material.dart';

import '../widgets/profile_avatar.dart';
import '../widgets/profile_list_tile.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height - 90,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const AspectRatio(
                aspectRatio: 2 / 1,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).canvasColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(48),
                      topRight: Radius.circular(48),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          children: [
                            const ProfileAvatar(),
                            const SizedBox(height: 16),
                            Text(
                              'Vestia Zeta',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const Text('XII MIPA 2')
                          ],
                        ),
                      ),
                      const ProfileListTile(
                        icon: Icons.call_rounded,
                        title: 'No. Telepon',
                        subtitle: '+62 812 3456 7890',
                      ),
                      const ProfileListTile(
                        icon: Icons.location_on_rounded,
                        title: 'Alamat',
                        subtitle:
                            'Jl. Raya Cibadak No. 1, Cibadak, Cimahi Utara, Kota Cimahi, Jawa Barat 40512',
                      ),
                      const ProfileListTile(
                        icon: Icons.school_rounded,
                        title: 'Status',
                        subtitle: 'Siswa Aktif Angkatan 2021 ',
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        child: Column(children: [
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 32,
                                ),
                              ),
                              icon: const Icon(Icons.edit_rounded),
                              label: Container(
                                margin: const EdgeInsets.only(left: 16),
                                alignment: Alignment.centerLeft,
                                child: const Text('Edit Profil'),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.logout_rounded),
                              label: Container(
                                margin: const EdgeInsets.only(left: 16),
                                alignment: Alignment.centerLeft,
                                child: const Text('Keluar'),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Theme.of(context).colorScheme.error,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 32,
                                ),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
