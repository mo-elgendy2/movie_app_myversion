part of 'slider_controller_cubit.dart';

sealed class SliderControllerState {}

final class SliderControllerInitial extends SliderControllerState {}

final class SliderControllerLoading extends SliderControllerState {}

final class SliderControllerSuccess extends SliderControllerState {
  final List<String> posters;

  SliderControllerSuccess({required this.posters});
}

final class SliderControllerFailure extends SliderControllerState {
  final Exception e;

  SliderControllerFailure({required this.e});
}
