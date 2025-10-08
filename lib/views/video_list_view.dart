// views/video_list_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/video_controller.dart';
import 'video_player_view.dart';
import 'widgets/video_list_item.dart';
import '../models/video.dart';

class VideoListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<VideoController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reproductor de Videos'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Buscar video...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: controller.search,
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: controller.videos.length,
              itemBuilder: (context, index) {
                final Video video = controller.videos[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      controller.selectVideo(video);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VideoPlayerView(video: video),
                        ),
                      );
                    },
                    child: VideoListItem(video: video),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
