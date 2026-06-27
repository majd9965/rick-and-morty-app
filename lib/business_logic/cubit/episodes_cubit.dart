import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/episode.dart';
import '../../data/repository/characters_repository.dart';

part 'episodes_state.dart';

class EpisodesCubit extends Cubit<EpisodesState> {
  final CharactersRepository charactersRepository;

  EpisodesCubit(this.charactersRepository) : super(EpisodesInitial());

  Future<void> getEpisode(int id) async {
    emit(EpisodeLoading());

    try {
      final episode = await charactersRepository.getEpisodeById(id);
      emit(EpisodeLoaded(episode));
    } catch (e) {
      emit(EpisodeError(e.toString()));
    }
  }
}