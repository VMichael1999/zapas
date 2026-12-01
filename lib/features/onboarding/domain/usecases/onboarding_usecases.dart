import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';

class OnboardingStep extends Equatable {
  const OnboardingStep({
    required this.index,
    required this.colorwayId,
  });

  final int index;
  final String colorwayId;

  @override
  List<Object?> get props => [index, colorwayId];
}

abstract class OnboardingRepository {
  Future<Either<Failure, List<OnboardingStep>>> getSteps();
  Future<Either<Failure, Unit>> completeOnboarding();
}

@lazySingleton
class GetOnboardingStepsUseCase
    extends UseCase<List<OnboardingStep>, NoParams> {
  GetOnboardingStepsUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, List<OnboardingStep>>> call(NoParams params) {
    return _repository.getSteps();
  }
}

@lazySingleton
class CompleteOnboardingUseCase extends UseCase<Unit, NoParams> {
  CompleteOnboardingUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return _repository.completeOnboarding();
  }
}
