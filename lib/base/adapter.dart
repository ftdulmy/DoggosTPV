import 'package:doggos_tpv/base/response.dart';

abstract interface class Adapter<I, O> {
  Response<O> execute(I input);
}
