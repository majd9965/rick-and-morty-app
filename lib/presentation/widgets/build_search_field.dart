import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../business_logic/cubit/characters_cubit.dart';
import '../../core/constants/app_colors.dart';



class BuildSearchField extends StatelessWidget {
    const BuildSearchField({super.key, required this.searchTextController});
  final TextEditingController searchTextController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: searchTextController,
        cursorColor: MyColors.myGray,
        decoration: InputDecoration(
          hintText: 'Find a character...',icon: Icon(Icons
            .person) ,
          border: InputBorder.none,
          hintStyle: TextStyle(color: Colors.black54, fontSize: 18,),
        ),
        style: TextStyle(color: MyColors.myGray, fontSize: 18),
        onChanged: (searchedCharacter) {
          context.read<CharactersCubit>().getSearchedCharacters(
            searchedCharacter,
          );
        },
      ),
    );
  }
}





