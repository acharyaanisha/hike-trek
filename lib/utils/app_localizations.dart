import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/language/language_bloc.dart';

class AppLocalizations {
  static const supportedLocales = [Locale('en'), Locale('es')];

  static const _localizedValues = {
    'en': {
      'appTitle': 'Hike & Trek',
      'welcome': 'Welcome to Hike & Trek',
      'loginSubtitle':
          'Login using your phone number to discover hikes and treks near you.',
      'savedPlaces': 'Saved Places',
      'completed': 'Completed',
      'discoverAll': 'Discover All',
      'profile': 'Profile',
      'settings': 'Settings',
      'theme': 'Dark Theme',
      'language': 'Language',
      'selectLanguage': 'Select language',
      'addNewPlace': 'Add New Place',
      'addPlace': 'Add Place',
      'enterPlaceName': 'Enter place name',
      'description': 'Description',
      'enterDescription': 'Enter description',
      'category': 'Category',
      'difficulty': 'Difficulty',
      'durationHours': 'Duration (hours)',
      'distanceKm': 'Distance (km)',
      'elevationMeters': 'Elevation (m)',
      'latitude': 'Latitude',
      'longitude': 'Longitude',
      'images': 'Images (comma separated URLs)',
      'skipLogin': 'Skip login and explore demo',
      'noSavedPlaces': 'You have no saved places yet.',
      'explore': 'Explore',
      'trailMap': 'Trail Map',
    },
    'es': {
      'appTitle': 'Senderos y Trekking',
      'welcome': 'Bienvenido a Senderos y Trekking',
      'loginSubtitle':
          'Inicia sesión con tu número de teléfono para descubrir rutas cerca de ti.',
      'savedPlaces': 'Lugares Guardados',
      'completed': 'Completados',
      'discoverAll': 'Descubrir Todos',
      'profile': 'Perfil',
      'settings': 'Configuración',
      'theme': 'Tema oscuro',
      'language': 'Idioma',
      'selectLanguage': 'Selecciona idioma',
      'addNewPlace': 'Agregar Nuevo Lugar',
      'addPlace': 'Agregar Lugar',
      'enterPlaceName': 'Ingresa el nombre del lugar',
      'description': 'Descripción',
      'enterDescription': 'Ingresa la descripción',
      'category': 'Categoría',
      'difficulty': 'Dificultad',
      'durationHours': 'Duración (horas)',
      'distanceKm': 'Distancia (km)',
      'elevationMeters': 'Elevación (m)',
      'latitude': 'Latitud',
      'longitude': 'Longitud',
      'images': 'Imágenes (URLs separadas por comas)',
      'skipLogin': 'Saltar login y explorar demo',
      'noSavedPlaces': 'Aún no tienes lugares guardados.',
      'explore': 'Explorar',
      'trailMap': 'Mapa',
    },
  };

  static String t(BuildContext context, String key) {
    final locale = context.watch<LanguageBloc>().state.locale.languageCode;
    return _localizedValues[locale]?[key] ??
        _localizedValues['en']![key] ??
        key;
  }
}
