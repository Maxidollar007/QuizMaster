import 'package:audioplayers/audioplayers.dart';

class AudioPlayers {
  static final AudioPlayer _player = AudioPlayer();

  //Lecture de la musique

  static Future<void> playMusique(String file) async {
    await _player.play(AssetSource("song/$file"));
  }

  //Lecture de la musique en boucle

  static Future<void> playMusiqueLoop(String file) async {
    await _player.stop();
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(
      AssetSource("song/$file"),
    );
  }

  //Mettre en pause la musique

  static Future<void> paused() async {
    await _player.pause();
  }
  static Future<void> stopMusique() async {
    await _player.stop();
  }

  //Liberer les ressources si nécessaire (ne pas appeler si l'on veut réutiliser le player)
  static Future<void> dispose() async {
    await _player.dispose();
  }
}
