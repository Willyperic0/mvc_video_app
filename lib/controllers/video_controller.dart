// controllers/video_controller.dart

import 'package:flutter/foundation.dart';
import '../models/video.dart';

class VideoController extends ChangeNotifier {
  final List<Video> _allVideos = [
    Video(
      id: '_CpnJkjLfGY',
      title: 'EL ALPILITRO Y LA GANSITORTA',
      duration: '19:32',
    ),
    Video(id: 'owwNGocqc4I', title: 'NARCOMUSICAL', duration: '17:18'),
    Video(id: '_SY6789IjxM', title: 'FRANK BOHADA GET UP', duration: '16:33'),
    Video(
      id: 'S0SefYu07Ys',
      title: 'DE CORTAZAR A BAD BUNNY',
      duration: '18:34',
    ),
    Video(
      id: 'cvms1NrmmVQ',
      title: 'EL LEGADO DE JAIME GARZON',
      duration: '16:14',
    ),
  ];

  List<Video> _filteredVideos = [];
  Video? _selectedVideo;

  VideoController() {
    _filteredVideos = List.from(_allVideos);
  }

  List<Video> get videos => _filteredVideos;
  Video? get selectedVideo => _selectedVideo;

  void search(String query) {
    if (query.isEmpty) {
      _filteredVideos = List.from(_allVideos);
    } else {
      _filteredVideos = _allVideos
          .where((v) => v.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void selectVideo(Video video) {
    _selectedVideo = video;
    notifyListeners();
  }
}
