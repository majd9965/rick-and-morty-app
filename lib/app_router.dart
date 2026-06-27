import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/data/models/characters.dart';
import 'package:rick_and_morty/presentation/screens/character_details_screen.dart';
import 'package:rick_and_morty/presentation/screens/characters_screen.dart';
import 'package:rick_and_morty/presentation/screens/episode_details_screen.dart';

import 'business_logic/cubit/characters_cubit.dart';
import 'business_logic/cubit/episodes_cubit.dart';
import 'core/constants/app_strings.dart';
import 'data/repository/characters_repository.dart';
import 'data/web_services/characters_web_services.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;
  late EpisodesCubit episodesCubit;

  AppRouter() {
    charactersRepository = CharactersRepository(CharactersWebServices());
    charactersCubit = CharactersCubit(charactersRepository);
    episodesCubit = EpisodesCubit(charactersRepository);
  }

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Share existing cubit instances via BlocProvider.value to preserve state across navigation
      case charactersScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: charactersCubit,
            child: CharactersScreen(),
          ),
        );

      case characterDetailsScreen:
        final character = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetailsScreen(character: character),
        );

      case episodeDetailsScreen:
        final episodeId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: episodesCubit,
            child: EpisodeDetailsScreen(episodeId: episodeId),
          ),
        );

      default:
        return null;
    }
  }
}