import 'package:either_dart/either.dart';
import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/item_detail_entity.dart';
import '../repositories/home_repository.dart';

class GetItemDetailsUseCase {
  final HomeRepository homeRepository;
  GetItemDetailsUseCase({required this.homeRepository});

  Future<Either<FailureEntity, GeneralApiResponse<ItemDetailEntity>>> call(num itemId) {
    return homeRepository.getItemDetails(itemId);
  }
}
