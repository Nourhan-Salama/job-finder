import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Logo%20Cubits/logo-state.dart';

class LogoCubit extends Cubit<LogoState> {
  LogoCubit() : super(LogoInitial());

  Future<void> startLogoTimer() async{
    await Future.delayed(const Duration(seconds: 4));
    emit(LogoCompleted());
  }
}