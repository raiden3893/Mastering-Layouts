import 'package:flutter/material.dart';

class ProfileStats extends StatelessWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: ProfileStat(title: 'Publicaciones', value: '536'),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: ProfileStat(title: 'Seguidores', value: '5790'),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: ProfileStat(title: 'Seguidos', value: '10'),
        ),
      ],
    );
  }
}

class ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const ProfileStat({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
