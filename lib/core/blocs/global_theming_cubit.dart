import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'global_theming_state.dart';

class GlobalThemingCubit extends Cubit<GlobalThemingState> {
  GlobalThemingCubit() : super(GlobalThemingState.initial());

  static GlobalThemingCubit get(context) => BlocProvider.of(context);
}
