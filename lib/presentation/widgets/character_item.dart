import 'package:flutter/material.dart';
import 'package:rick_and_morty/core/constants/app_colors.dart';
import 'package:rick_and_morty/data/models/characters.dart';

import '../../core/constants/app_strings.dart';

class CharacterItem extends StatelessWidget {
  final Character character;

  const CharacterItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: EdgeInsets.all(4),
      padding: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      decoration: BoxDecoration(
        color: MyColors.myWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            characterDetailsScreen,
            arguments: character,
          );
        },
        child: GridTile(
          footer: Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            color: Colors.black54,
            alignment: Alignment.bottomCenter,
            child: Text(
              character.name,
              style: TextStyle(
                height: 1.3,
                fontSize: 16,

                color: MyColors.myWhite,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
          // Same tag as CharacterDetailsScreen — enables shared element transition
          child: Hero(
            tag: character.charId,
            child: Container(
              color: MyColors.myGray,
              child: character.image.isNotEmpty
                  ? FadeInImage.assetNetwork(
                      placeholder: 'assets/images/loading_gray.gif',
                      image: character.image,
                      fit: BoxFit.cover,
                      placeholderFit: BoxFit.none,
                    )
                  : Image.asset(
                      'assets/images/Empty_List.gif',
                      height: 100,
                      width: 100,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
