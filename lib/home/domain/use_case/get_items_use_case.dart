import 'package:either_dart/either.dart';
import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/item_entity.dart';
import '../repositories/home_repository.dart';

class GetItemsUseCase {
  final HomeRepository homeRepository;
  GetItemsUseCase({required this.homeRepository});

  Future<Either<FailureEntity, GeneralApiResponse<List<ItemEntity>>>> call(num sectionId) {
    return homeRepository.getItems(sectionId);
  }
}
