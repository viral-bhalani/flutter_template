import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../src/core/utils/environment.dart';
import '../../features/authentication/login/data/models/request/login_request.dart';
import '../../features/authentication/login/data/models/response/user.dart';
import '../../shared/repositories/session_repository.dart';
import '../helper/localization_helper.dart';
import 'api_constants.dart';
import 'dio_interceptor.dart';
import 'response/server_response.dart';

part 'api_client.g.dart';
part 'api_client_helper.dart';

typedef ServerListResponse<T> = ServerResponse<List<T>>;
typedef UserResponse = ServerResponse<User>;
typedef EmptyServerResponse = ServerResponse<ServerResponseEmpty?>;

@RestApi(baseUrl: Environment.baseUrl)
abstract class APIClient {
  factory APIClient(Dio dio, {String baseUrl}) = _APIClient;

  @POST(APIPath.login)
  Future<UserResponse> login(@Body() LoginRequest request);

  @GET(APIPath.userDetails)
  Future<UserResponse> userDetails(@Path("userId") String id);
}
