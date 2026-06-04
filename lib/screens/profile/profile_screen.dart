import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/language/language_bloc.dart';
import '../../bloc/place/place_bloc.dart';
import '../../bloc/theme/theme_bloc.dart';
import '../../constants/app_colors.dart';
import '../../utils/app_localizations.dart';
import '../../widgets/place_card.dart';

class ProfileScreen extends StatelessWidget {
  final bool showAppBar;
  const ProfileScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final themeState = context.watch<ThemeBloc>().state;
    final languageState = context.watch<LanguageBloc>().state;
    final currentLocale = languageState.locale.languageCode;
    final localeOptions = const {'en': 'English', 'es': 'Español'};

    final content = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.primary,
                child: Text(
                  authState.user?.name?.substring(0, 1).toUpperCase() ?? 'U',
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      authState.user?.name ?? 'Guest User',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authState.user?.phone ?? 'No phone number',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  context.read<AuthBloc>().add(const AuthLogoutRequested());
                  Navigator.of(context).pushReplacementNamed('/');
                },
                icon: const Icon(Icons.logout),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pushNamed('/admin'),
                icon: const Icon(Icons.admin_panel_settings),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            color: Theme.of(context).cardColor,
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.t(context, 'settings'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: Text(AppLocalizations.t(context, 'theme')),
                    subtitle: Text(
                      themeState.isDarkMode ? 'Enabled' : 'Disabled',
                    ),
                    value: themeState.isDarkMode,
                    onChanged: (_) =>
                        context.read<ThemeBloc>().add(const ToggleThemeEvent()),
                    secondary: Icon(
                      themeState.isDarkMode
                          ? Icons.dark_mode
                          : Icons.light_mode,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: AppLocalizations.t(context, 'language'),
                      border: const OutlineInputBorder(),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: currentLocale,
                        items: localeOptions.entries
                            .map(
                              (entry) => DropdownMenuItem(
                                value: entry.key,
                                child: Text(entry.value),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            context.read<LanguageBloc>().add(
                              LanguageChanged(Locale(value)),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            AppLocalizations.t(context, 'savedPlaces'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: BlocBuilder<PlaceBloc, PlaceState>(
              builder: (context, state) {
                final savedPlaces = state.places
                    .where((place) => place.isSaved)
                    .toList();
                if (savedPlaces.isEmpty) {
                  return Center(
                    child: Text(AppLocalizations.t(context, 'noSavedPlaces')),
                  );
                }
                return ListView.builder(
                  itemCount: savedPlaces.length,
                  itemBuilder: (context, index) {
                    final place = savedPlaces[index];
                    return PlaceCard(
                      place: place,
                      onTap: () {},
                      onToggleSaved: () => context.read<PlaceBloc>().add(
                        PlaceToggleSaved(place.id),
                      ),
                      onToggleCompleted: () => context.read<PlaceBloc>().add(
                        PlaceToggleCompleted(place.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );

    if (showAppBar) {
      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(title: Text(AppLocalizations.t(context, 'profile'))),
        body: content,
      );
    }

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: content,
    );
  }
}
