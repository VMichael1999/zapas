import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/onboarding/domain/usecases/onboarding_usecases.dart';

sealed class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => const [];
}

class OnboardingStarted extends OnboardingEvent {
  const OnboardingStarted();
}

class OnboardingNextPressed extends OnboardingEvent {
  const OnboardingNextPressed();
}

class OnboardingSkipped extends OnboardingEvent {
  const OnboardingSkipped();
}

class OnboardingState extends Equatable {
  const OnboardingState({
    this.steps = const [
      OnboardingStep(index: 0, colorwayId: 'rojo'),
      OnboardingStep(index: 1, colorwayId: 'azul'),
      OnboardingStep(index: 2, colorwayId: 'volt'),
    ],
    this.currentIndex = 0,
    this.completed = false,
  });

  final List<OnboardingStep> steps;
  final int currentIndex;
  final bool completed;

  bool get isLast => currentIndex >= steps.length - 1;
  OnboardingStep get currentStep => steps[currentIndex];

  OnboardingState copyWith({
    List<OnboardingStep>? steps,
    int? currentIndex,
    bool? completed,
  }) {
    return OnboardingState(
      steps: steps ?? this.steps,
      currentIndex: currentIndex ?? this.currentIndex,
      completed: completed ?? this.completed,
    );
  }

  @override
  List<Object?> get props => [steps, currentIndex, completed];
}

@injectable
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc(this._getSteps, this._completeOnboarding)
      : super(const OnboardingState()) {
    on<OnboardingStarted>(_onStarted);
    on<OnboardingNextPressed>(_onNext);
    on<OnboardingSkipped>(_onSkipped);
  }

  final GetOnboardingStepsUseCase _getSteps;
  final CompleteOnboardingUseCase _completeOnboarding;

  Future<void> _onStarted(
    OnboardingStarted event,
    Emitter<OnboardingState> emit,
  ) async {
    final result = await _getSteps(const NoParams());
    result.fold(
      (_) {},
      (steps) => emit(state.copyWith(steps: steps, currentIndex: 0, completed: false)),
    );
  }

  Future<void> _onNext(
    OnboardingNextPressed event,
    Emitter<OnboardingState> emit,
  ) async {
    if (!state.isLast) {
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    } else {
      await _completeOnboarding(const NoParams());
      emit(state.copyWith(completed: true));
    }
  }

  Future<void> _onSkipped(
    OnboardingSkipped event,
    Emitter<OnboardingState> emit,
  ) async {
    await _completeOnboarding(const NoParams());
    emit(state.copyWith(completed: true));
  }
}
