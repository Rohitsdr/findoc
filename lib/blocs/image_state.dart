part of 'image_bloc.dart';

abstract class ImageState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ImageInitial extends ImageState {}
class ImageLoading extends ImageState {}
class ImageLoaded extends ImageState {
  final List images;
  ImageLoaded(this.images);
  @override
  List<Object?> get props => [images];
}
class ImageError extends ImageState {
  final String error;
  ImageError(this.error);
  @override
  List<Object?> get props => [error];
}
