import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/place/place_bloc.dart';
import '../../bloc/theme/theme_bloc.dart';
import '../../constants/app_colors.dart';
import '../../utils/app_localizations.dart';
import '../../widgets/place_card.dart';
import '../../widgets/category_filter.dart';
import '../../widgets/loading_error.dart';
import '../../widgets/custom_bottom_navigation_bar.dart';
import '../place_details/place_details_screen.dart';
import '../profile/profile_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<PlaceBloc>().add(const PlaceRequested());
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? AppLocalizations.t(context, 'explore')
              : _selectedIndex == 1
              ? AppLocalizations.t(context, 'trailMap')
              : AppLocalizations.t(context, 'profile'),
        ),
      ),
      body: BlocBuilder<PlaceBloc, PlaceState>(
        builder: (context, state) {
          if (_selectedIndex == 2) {
            return const ProfileScreen(showAppBar: false);
          }

          if (state.status == PlaceStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == PlaceStatus.failure) {
            return LoadingError(
              message: state.error ?? 'Unable to load places',
              onRetry: () =>
                  context.read<PlaceBloc>().add(const PlaceRequested()),
            );
          }

          if (_selectedIndex == 1) {
            return const MapScreen(embedded: true);
          }

          final savedPlaces = state.places
              .where((place) => place.isSaved)
              .toList();
          final completedPlaces = state.places
              .where((place) => place.isCompleted)
              .toList();

          return RefreshIndicator(
            onRefresh: () async => context.read<PlaceBloc>().add(
              PlaceFilterChanged(state.categoryFilter),
            ),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CategoryFilter(
                      selectedCategory: state.categoryFilter ?? 'all',
                      onChanged: (category) => context.read<PlaceBloc>().add(
                        PlaceFilterChanged(category),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (savedPlaces.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Saved Places',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  if (savedPlaces.isNotEmpty)
                    SizedBox(
                      height: 220,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemCount: savedPlaces.length,
                        itemBuilder: (context, index) {
                          final place = savedPlaces[index];
                          return SizedBox(
                            width: 320,
                            child: PlaceCard(
                              place: place,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      PlaceDetailsScreen(place: place),
                                ),
                              ),
                              onToggleSaved: () => context
                                  .read<PlaceBloc>()
                                  .add(PlaceToggleSaved(place.id)),
                              onToggleCompleted: () => context
                                  .read<PlaceBloc>()
                                  .add(PlaceToggleCompleted(place.id)),
                            ),
                          );
                        },
                      ),
                    ),
                  if (completedPlaces.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Text(
                        'Completed',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  if (completedPlaces.isNotEmpty)
                    ...completedPlaces.map(
                      (place) => PlaceCard(
                        place: place,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PlaceDetailsScreen(place: place),
                          ),
                        ),
                        onToggleSaved: () => context.read<PlaceBloc>().add(
                          PlaceToggleSaved(place.id),
                        ),
                        onToggleCompleted: () => context.read<PlaceBloc>().add(
                          PlaceToggleCompleted(place.id),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Text(
                      'Discover All',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  ...state.places.map(
                    (place) => PlaceCard(
                      place: place,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PlaceDetailsScreen(place: place),
                        ),
                      ),
                      onToggleSaved: () => context.read<PlaceBloc>().add(
                        PlaceToggleSaved(place.id),
                      ),
                      onToggleCompleted: () => context.read<PlaceBloc>().add(
                        PlaceToggleCompleted(place.id),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavItemTapped,
      ),
    );
  }
}
