import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/core/constants/app_colors.dart';
import '../../business_logic/cubit/episodes_cubit.dart';

class EpisodeDetailsScreen extends StatelessWidget {
  final int episodeId;

  const EpisodeDetailsScreen({super.key, required this.episodeId});

  @override
  Widget build(BuildContext context) {
    // Fetch every time the screen is navigated to — episodes aren't cached
    context.read<EpisodesCubit>().getEpisode(episodeId);

    return Scaffold(
      backgroundColor: MyColors.myGray,
      appBar: AppBar(
        backgroundColor: MyColors.myYellow,
        title: Text('Episode Details', style: TextStyle(color: MyColors.myGray)),
      ),
      body: BlocBuilder<EpisodesCubit, EpisodesState>(
        builder: (context, state) {
          if (state is EpisodeLoading) {
            return Center(
              child: CircularProgressIndicator(color: MyColors.myYellow),
            );
          } else if (state is EpisodeLoaded) {
            final episode = state.episode;
            return Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    episode.name,
                    style: TextStyle(
                      color: MyColors.myWhite,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  _buildInfo('Episode:', episode.episode),
                  SizedBox(height: 8),
                  _buildInfo('Air Date:', episode.airDate),
                  SizedBox(height: 8),
                  _buildInfo('Characters:', '${episode.characters.length} characters'),
                ],
              ),
            );
          } else if (state is EpisodeError) {
            return Center(
              child: Text(
                'Error: ${(state).message}',
                style: TextStyle(color: Colors.red),
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget _buildInfo(String title, String value) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$title ',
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
}