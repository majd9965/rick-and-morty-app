part of 'characters_cubit.dart';

abstract class CharactersState {}

class CharactersInitial extends CharactersState {}

class CharactersLoaded extends CharactersState {
  final List<Character> characters;

  CharactersLoaded(this.characters);
}

class CharactersLoading extends CharactersState {}

class CharactersError extends CharactersState {
  final String message;

  CharactersError(this.message);
}
