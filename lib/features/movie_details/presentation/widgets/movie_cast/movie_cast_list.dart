import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movie_cast/get_movie_cast_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_cast/custom_cast_shape.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../data/models/movie_credits_model.dart';

class MovieCastList extends StatefulWidget {
  const MovieCastList({
    super.key,
  });
  @override
  State<MovieCastList> createState() => _MovieCastListState();
}

class _MovieCastListState extends State<MovieCastList> {
  int itemCount = 7;
  late GetMovieCastState st;
  @override
  void initState() {
    super.initState();
    st = context.read<GetMovieCastCubit>().state;
    if (st is GetMovieCastSuccess) {
      setState(() {
        itemCount = (st as GetMovieCastSuccess).casts.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetMovieCastCubit, GetMovieCastState>(
      builder: (context, state) {
        return GridView.builder(
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemCount: itemCount,
          itemBuilder: (context, index) {
            switch (state) {
              case GetMovieCastLoading():
                return Skeletonizer(
                    enabled: true,
                    ignoreContainers: true,
                    child: CustomCastShape(
                        imagePath:
                            "https://avatars.githubusercontent.com/u/35440139?v=4",
                        name: "person"));

              case GetMovieCastSuccess(casts: List<Cast> casts):
                {
                  itemCount = casts.length;
                  return CustomCastShape(
                      imagePath: casts[index].profilePath,
                      name: casts[index].name);
                }
              case GetMovieCastInitial():
                return Container();
              case GetMovieCastFailed(e: String e):
                return Center(
                  child: Text(e),
                );
            }
          },
        );
      },
    );
  }
}
