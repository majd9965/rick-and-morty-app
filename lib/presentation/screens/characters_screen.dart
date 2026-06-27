import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:rick_and_morty/core/constants/app_colors.dart';
import 'package:rick_and_morty/presentation/widgets/build_search_field.dart';

import '../../business_logic/cubit/characters_cubit.dart';
import '../../data/models/characters.dart';
import '../widgets/character_item.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<Character> allCharacters;
  late TextEditingController searchTextController;
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    searchTextController = TextEditingController();
    BlocProvider.of<CharactersCubit>(context).getAllCharacters();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  Widget buildBlocWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = (state).characters;
          return buildCharactersList();
        } else if (state is CharactersError) {
          return buildErrorWidget(state.message);
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget showLoadingIndicator() {
    return Center(child: CircularProgressIndicator(color: MyColors.myYellow));
  }

  Widget buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 60, color: MyColors.myYellow),
          SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(color: MyColors.myWhite, fontSize: 18),
          ),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              style: TextStyle(color: Colors.grey, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.myYellow,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              BlocProvider.of<CharactersCubit>(context).getAllCharacters();
            },
            icon: Icon(Icons.refresh, color: MyColors.myGray),
            label: Text(
              'Retry',
              style: TextStyle(color: MyColors.myGray, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCharactersList() {
    return Container(
      color: MyColors.myGray,
      child: GridView.builder(
        itemCount: allCharacters.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2 / 3,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
        ),
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          return CharacterItem(character: allCharacters[index]);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.myYellow,
        title: AnimatedSwitcher(
          duration:  Duration( milliseconds: 250 ) ,
          transitionBuilder: (child, animation) {
            return _buildSearchTransition(child, animation);
          },
          // Swap between title and search bar with a slide+fade transition
          child: isSearching
              ? Row( key: ValueKey('search')  ,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isSearching = !isSearching;
                        });
                        BlocProvider.of<CharactersCubit>(context).resetFilter();

                        searchTextController.clear();
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: BuildSearchField(
                        searchTextController: searchTextController,
                      ),
                    ),
                  ],
                )
              : Text('Characters', key: ValueKey('title'),style: TextStyle(color: MyColors.myGray)),
        ),
        actions: [
          if (!isSearching)
            IconButton(
              icon: Icon(Icons.search, size: 30),
              onPressed: () => setState(() => isSearching = true),
            )
          else
            IconButton(
              icon: Icon(Icons.close, size: 30),
              onPressed: () {
                searchTextController.clear();
                BlocProvider.of<CharactersCubit>(context).resetFilter();
              },
            ),
        ],
      ),

      // Offline check wraps the entire content — show a full-screen retry before any API call attempt
      body: OfflineBuilder(
        connectivityBuilder: (context, connectivity, child) {
          final isConnected = !connectivity.contains(ConnectivityResult.none);
      if (!isConnected) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wifi_off_rounded,
                size: 80,
                color: MyColors.myYellow,
              ),
              SizedBox(height: 16),
              Text(
                'No Internet Connection',
                style: TextStyle(
                  color: MyColors.myWhite,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Please check your connection and try again',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyColors.myYellow,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  BlocProvider.of<CharactersCubit>(context).getAllCharacters();
                },
                icon: Icon(Icons.refresh, color: MyColors.myGray),
                label: Text(
                  'Retry',
                  style: TextStyle(
                    color: MyColors.myGray,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }

      return child;
    },
    child: buildBlocWidget(),
    ),
    );
  }

  Widget _buildSearchTransition(Widget child, Animation<double> animation) {
    final curved = CurvedAnimation(parent: animation, curve: Curves.bounceIn);

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(1, 0),
          end: Offset(0, 0),
        ).animate(curved),
        child: child,
      ),
    );
  }
}
