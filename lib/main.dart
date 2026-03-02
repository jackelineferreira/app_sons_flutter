import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() {
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Sons',
      debugShowCheckedModeBanner: false,
      home: TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatelessWidget {
  Future<void> tocarSom(String caminho) async {
    final player = AudioPlayer();
    await player.setAsset(caminho);
    await player.play();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sons Interativos'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  tocarSom('assets/sons/som1.ogg');
                },
                child: Text('Tocar Som 1'),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  tocarSom('assets/sons/som2.ogg');
                },
                child: Text('Tocar Som 2'),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  tocarSom('assets/sons/som3.ogg');
                },
                child: Text('Tocar Som 3'),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  tocarSom('assets/sons/som4.ogg');
                },
                child: Text('Tocar Som 4'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
