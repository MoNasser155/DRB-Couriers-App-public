import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'global_theming_state.dart';

class GlobalThemingCubit extends Cubit<GlobalThemingState> {
  GlobalThemingCubit() : super(GlobalThemingInitial());
}
