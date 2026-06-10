part of 'api_client.dart';

typedef TokenExpiredHandler = void Function();

extension APIClientX on APIClient {
  static TokenExpiredHandler? tokenExpiredHandler;

  static APIClient instance() {
    final dio = Dio(BaseOptions(
        baseUrl: Environment.baseUrl,
        contentType: 'application/json',
        validateStatus: (status) {
          if (status != null &&
              ((status >= 200 && status < 300) ||
                  (status >= 400 && status < 500))) {
            return true;
          }
          return false;
        },
        receiveTimeout: const Duration(minutes: 1),
        connectTimeout: const Duration(minutes: 1)))
      ..interceptors.add(InterceptorsWrapper(
        onRequest: (request, handler) async {
          final token = await SessionRepository().getAuthToken();

          if (token != null && token != '') {
            request.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(request);
        },
        onError: (error, handler) async {
          if (error.type == DioExceptionType.unknown &&
              error.error != null &&
              error.error is SocketException) {
            handler.next(error.copyWith(
                message:
                    LocalizationHelper.unknownInternetNotAvailableMessage));
          } else {
            handler.next(error.copyWith(
                message: LocalizationHelper.unknownErrorMessage));
          }
        },
        onResponse: (response, handler) async {
          if (response.statusCode == 401) {
            final tokenExpiredHandler = APIClientX.tokenExpiredHandler;
            if (tokenExpiredHandler != null) {
              tokenExpiredHandler();
            }
          }
          handler.next(response);
        },
      ))
      ..interceptors.add(DioInterceptor());

    final restClient = APIClient(dio, baseUrl: Environment.baseUrl);
    return restClient;
  }
}
