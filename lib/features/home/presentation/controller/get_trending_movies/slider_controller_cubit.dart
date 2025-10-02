import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';

part 'slider_controller_state.dart';

class SliderControllerCubit extends Cubit<SliderControllerState> {
  final MovieRepo _repo;

  SliderControllerCubit({required MovieRepo repo})
      : _repo = repo,
        super(SliderControllerInitial());

  Future<void> getMoviesPoster() async {
    emit(SliderControllerLoading());
    try {
      final res = await _repo.getMoviesPoster();
      emit(SliderControllerSuccess(posters: res.imagesUrl));
    } on Exception catch (e) {
      emit(SliderControllerFailure(e: e));
    }
  }
}
