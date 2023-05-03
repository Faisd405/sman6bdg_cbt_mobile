import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletons/skeletons.dart';

import '../providers/profile.dart';
import '../widgets/greeting.dart';

class Home extends StatelessWidget {
  static const String routeName = '/home';

  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> getProfile() {
      final profile = Provider.of<Profile>(context);

      if (profile.data == null) {
        return profile.getProfile();
      }

      return Future.value();
    }

    return Scaffold(
      body: Consumer<Profile>(builder: (context, profile, child) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          width: double.infinity,
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(height: 32),
              SizedBox(
                height: 58,
                child: FutureBuilder(
                  future: getProfile(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SkeletonParagraph(
                        style: const SkeletonParagraphStyle(
                          lineStyle: SkeletonLineStyle(
                            height: 11,
                            randomLength: true,
                          ),
                          lines: 3,
                          spacing: 2.5,
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Text(
                        'Error',
                        style: Theme.of(context).textTheme.titleLarge,
                      );
                    } else {
                      return Greeting(
                        name: profile.data!.name,
                        classroom: profile.data!.classroom!,
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 200,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Ujian Mendatang',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ListView.builder(
                physics: const ClampingScrollPhysics(),
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(16),
                      ),
                    ),
                    tileColor: Colors.white,
                    title: const Text(
                      'PTS Matematika',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text('Senin, 12 April 2021'),
                    trailing: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Mulai'),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
