import 'package:flutter/material.dart';
import 'package:rick_and_morty/core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

import '../../data/models/characters.dart';

class CharacterDetailsScreen extends StatelessWidget {
  const CharacterDetailsScreen({super.key, required this.character});

  final Character character;

  Widget buildSliverAppbar() {
    return SliverAppBar(
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      backgroundColor: MyColors.myGray,
      flexibleSpace: FlexibleSpaceBar(
        // centerTitle: true,
        title: Text(
          character.name,
          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),

          textAlign: TextAlign.start,
        ),
        // Shared element — tags match CharacterItem's Hero for a seamless grid-to-detail transition
        background: Hero(
          tag: character.charId,
          child: Image.network(character.image, fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget characterInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.clip,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              color: MyColors.myWhite,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(color: MyColors.myWhite, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget buildDivider(double endIndent) {
    return Divider(
      color: MyColors.myYellow,
      height: 30,
      thickness: 2,
      endIndent: endIndent,
    );
  }

  // API returns episode URLs like "https://rickandmortyapi.com/api/episode/1" — grab the numeric ID
  int extractEpisodeNumber(String url) {
    return int.parse(url.split('/').last);
  }

  Widget buildEpisodesList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Episodes:',
          style: TextStyle(
            color: MyColors.myWhite,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        buildDivider(260),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: character.appearanceOfEpisodes.map((url) {
            final epNumber = extractEpisodeNumber(url);

            return InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  episodeDetailsScreen,
                  arguments: epNumber,
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 55,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: MyColors.myYellow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'EP $epNumber',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: MyColors.myGray,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.myGray,
      body: CustomScrollView(
        slivers: [
          buildSliverAppbar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.fromLTRB(14, 14, 14, 30),
                padding: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    characterInfo('status: ', character.ifDeadOrAlive),
                    buildDivider(315),
                    characterInfo('species: ', character.species),
                    buildDivider(300),
                    characterInfo('gender: ', character.gender),
                    buildDivider(310),
                    characterInfo('origin: ', character.origin),
                    buildDivider(310),
                    characterInfo('location: ', character.location),
                    buildDivider(290),
                    if (character.type.isNotEmpty) ...[
                      characterInfo('type: ', character.type),
                      buildDivider(305),
                    ],
                    buildEpisodesList(context),
                    // Extra scroll space so content doesn't sit flush against the bottom edge
                    SizedBox(height: 600),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
