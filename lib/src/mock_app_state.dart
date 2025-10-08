import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:googleapis/youtube/v3.dart';

class MockAuthedUserPlaylists extends ChangeNotifier {
  MockAuthedUserPlaylists() {
    _isLoggedIn = false;
    _createMockData();
  }

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void loginWithApiKey() {
    _isLoggedIn = true;
    notifyListeners();
  }

  final List<Playlist> _playlists = [];
  List<Playlist> get playlists => UnmodifiableListView(_playlists);

  final Map<String, List<PlaylistItem>> _playlistItems = {};
  
  List<PlaylistItem> playlistItems({required String playlistId}) {
    if (!_playlistItems.containsKey(playlistId)) {
      _playlistItems[playlistId] = _createMockPlaylistItems(playlistId);
    }
    return UnmodifiableListView(_playlistItems[playlistId]!);
  }

  void _createMockData() {
    // Create mock playlists
    for (int i = 1; i <= 10; i++) {
      final playlist = Playlist();
      playlist.id = 'playlist_$i';
      
      // Create snippet
      final snippet = PlaylistSnippet();
      snippet.title = 'Flutter Playlist $i';
      snippet.description = 'Esta es una playlist de ejemplo número $i con contenido de Flutter y desarrollo móvil.';
      
      // Create thumbnails
      final thumbnails = ThumbnailDetails();
      final defaultThumb = Thumbnail();
      defaultThumb.url = 'https://i.ytimg.com/vi/dQw4w9WgXcQ/default.jpg';
      defaultThumb.width = 120;
      defaultThumb.height = 90;
      thumbnails.default_ = defaultThumb;
      
      snippet.thumbnails = thumbnails;
      playlist.snippet = snippet;
      
      // Create content details
      final contentDetails = PlaylistContentDetails();
      contentDetails.itemCount = 5 + (i * 2); // Varying number of items
      playlist.contentDetails = contentDetails;
      
      _playlists.add(playlist);
    }
  }

  List<PlaylistItem> _createMockPlaylistItems(String playlistId) {
    final items = <PlaylistItem>[];
    final playlistNumber = playlistId.split('_').last;
    
    for (int i = 1; i <= 5; i++) {
      final item = PlaylistItem();
      item.id = '${playlistId}_item_$i';
      
      final snippet = PlaylistItemSnippet();
      snippet.title = 'Video $i de Playlist $playlistNumber';
      snippet.description = 'Descripción del video $i que explica conceptos importantes de Flutter.';
      snippet.videoOwnerChannelTitle = 'Flutter Dev Channel';
      
      // Create resource ID - simplified
      final resourceId = ResourceId();
      resourceId.videoId = 'video_${playlistId}_$i';
      snippet.resourceId = resourceId;
      
      // Create thumbnails
      final thumbnails = ThumbnailDetails();
      final highThumb = Thumbnail();
      highThumb.url = 'https://i.ytimg.com/vi/dQw4w9WgXcQ/hqdefault.jpg';
      highThumb.width = 480;
      highThumb.height = 360;
      thumbnails.high = highThumb;
      
      snippet.thumbnails = thumbnails;
      item.snippet = snippet;
      
      items.add(item);
    }
    
    return items;
  }
}