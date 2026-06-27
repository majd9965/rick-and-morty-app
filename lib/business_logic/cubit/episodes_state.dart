part of 'episodes_cubit.dart';

abstract class EpisodesState {}

class EpisodesInitial extends EpisodesState {}

class EpisodeLoading extends EpisodesState {}

class EpisodeLoaded extends EpisodesState {
  final Episode episode;

  EpisodeLoaded(this.episode);
}

class EpisodeError extends EpisodesState {
  final String message;

  EpisodeError(this.message);
}
