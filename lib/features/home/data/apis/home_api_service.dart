import 'package:dio/dio.dart';
import 'package:doc_doc_app/core/networking/api_constant.dart';
import 'package:doc_doc_app/features/home/data/apis/home_api_constants.dart';
import 'package:doc_doc_app/features/home/data/models/specialization_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'home_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class HomeApiService {
  factory HomeApiService(Dio dio) = _HomeApiService;

  @GET(HomeApiConstants.specializationEP)
  Future<SpecializationResponseModel> getSpecialization();
}
