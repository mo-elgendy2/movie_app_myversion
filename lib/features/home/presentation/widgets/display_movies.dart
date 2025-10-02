import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/home/presentation/controller/get_trending_movies/slider_controller_cubit.dart';

class DisplayMovies extends StatelessWidget {
  const DisplayMovies({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SliderControllerCubit, SliderControllerState>(
      listener: (context, state) {
        if (state is SliderControllerFailure) {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Error happened : ${state.e.runtimeType}"),
                content: Text(state.e.toString()),
              );
            },
          );
        }
      },
      buildWhen: (previous, current) =>
          previous != current && current is SliderControllerLoading ||
          current is SliderControllerSuccess,
      builder: (context, state) {
        if (state is SliderControllerLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is SliderControllerSuccess) {
          return CarouselSlider.builder(
            options: CarouselOptions(
              height: 250,
              autoPlay: true,
              enableInfiniteScroll: true,
              viewportFraction: .14.w,
            ),
            itemCount: state.posters.length,
            itemBuilder: (context, index, realIndex) {
              return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Image.network(
                  '${NetworkConstants.imageUrl}${state.posters[index]}',
                  fit: BoxFit.cover,
                ),
              );
            },
          );
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}
