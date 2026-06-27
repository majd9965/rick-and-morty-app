import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/characters.dart';
import '../../data/repository/characters_repository.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;
  List<Character> characters = [];
  List<Character> searchedCharacters = [];

  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  void getAllCharacters() async {
    emit(CharactersLoading());
    try {
      characters = await charactersRepository.getAllCharacters();
      emit(CharactersLoaded(characters));
    } catch (e) {
      emit(CharactersError(e.toString()));
    }
  }

  // Filter locally from the already-cached list instead of a new API call
  void getSearchedCharacters(String query) {
    if (query.isEmpty) {
      emit(CharactersLoaded(characters));
    } else {
      searchedCharacters = characters.where(  (element) =>element.name
          .toLowerCase().startsWith(query.trim().toLowerCase())
         ).toList();
      emit(CharactersLoaded(searchedCharacters));

    }
  }


  void resetFilter() {
    emit(CharactersLoaded(characters));
  }

}
