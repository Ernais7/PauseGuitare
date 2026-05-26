import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pauseguitare/models/programme_artist.dart';
import 'package:pauseguitare/services/programme_api.dart';
import 'package:pauseguitare/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key});

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
  // liste des programmes favoris
  List<ProgrammeArtist> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  // charger les favoris depuis SharedPreferences + l'API
  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);

    final prefs = await SharedPreferences.getInstance();
    final favoriteIds = prefs.getStringList('favorites') ?? [];

    if (favoriteIds.isEmpty) {
      setState(() {
        _favorites = [];
        _isLoading = false;
      });
      return;
    }

    try {
      // récupérer tous les programmes et filtrer par favoris
      final programmes = await ProgrammeApi().getAll();
      final List<ProgrammeArtist> favorites = [];

      for (var programme in programmes) {
        for (var artist in programme.programmeArtists!) {
          if (favoriteIds.contains((artist as ProgrammeArtist).id)) {
            favorites.add(artist);
          }
        }
      }

      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  // supprimer un favori
  Future<void> _removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList('favorites') ?? [];

    favorites.removeWhere((favId) => favId == id);
    await prefs.setStringList('favorites', favorites);

    // mettre à jour la liste affichée
    setState(() {
      _favorites.removeWhere((artist) => artist.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_outline, size: 60, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun favori pour le moment',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(10),
      itemCount: _favorites.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final artist = _favorites[index];
        return _FavoriteItem(
          programmeArtist: artist,
          onRemove: () => _removeFavorite(artist.id!),
        );
      },
    );
  }
}

class _FavoriteItem extends StatelessWidget {
  final ProgrammeArtist programmeArtist;
  final VoidCallback onRemove;

  const _FavoriteItem({
    required this.programmeArtist,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    // formater la date
    String formattedDay = '';
    try {
      formattedDay = DateFormat('E dd/MM', 'fr_FR')
          .format(DateTime.parse(programmeArtist.day!));
    } catch (_) {
      formattedDay = programmeArtist.day ?? '';
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // photo de l'artiste
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(
              'http://10.0.2.2:3000/images/artists/${programmeArtist.artistPoster}',
            ),
          ),
          const SizedBox(width: 12),
          // informations
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  programmeArtist.artistName ?? '',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 14),
                    const SizedBox(width: 4),
                    Text(formattedDay),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.access_time_outlined, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${programmeArtist.timeStart} - ${programmeArtist.timeEnd}',
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14),
                    const SizedBox(width: 4),
                    Text(programmeArtist.stage ?? ''),
                  ],
                ),
              ],
            ),
          ),
          // bouton supprimer
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.favorite),
            color: AppColors.primary,
            tooltip: 'Retirer des favoris',
          ),
        ],
      ),
    );
  }
}
