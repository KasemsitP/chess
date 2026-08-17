


import 'package:fpdart/fpdart.dart';
import 'package:mobile_chess/core/error/failures.dart';

abstract interface class UseCase<SuccessType , Params > {
  Future<Either<Failures,SuccessType>> call(Params  params);
}

class NoParams {}