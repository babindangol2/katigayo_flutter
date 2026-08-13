
// login_uc.dart - speedzcode advance AI for lightning fast development
import '../../../../core/utils/base_util.dart';
import '../../../../core/utils/typedef.dart';
import '../entity/login_entity.dart';
import '../entity/login_param.dart';
import '../repository/login_rp.dart';

class LoginUc extends BaseUseCase<LoginEntity, LoginParam> {
  final LoginRp _repository;
  
  LoginUc(this._repository);
  
  @override
  ResultFuture<LoginEntity> call({required LoginParam param}) {
    throw UnimplementedError();
  }
}