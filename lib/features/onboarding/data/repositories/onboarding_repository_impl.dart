import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/features/onboarding/domain/usecases/onboarding_usecases.dart';

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  static const List<OnboardingStep> _steps = [
    OnboardingStep(index: 0, colorwayId: 'rojo'),
    OnboardingStep(index: 1, colorwayId: 'azul'),
    OnboardingStep(index: 2, colorwayId: 'volt'),
  ];

  @override
  Future<Either<Failure, List<OnboardingStep>>> getSteps() async =>
      const Right(_steps);

  @override
  Future<Either<Failure, Unit>> completeOnboarding() async => const Right(unit);
}
