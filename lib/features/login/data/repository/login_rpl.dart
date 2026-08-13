
// login_rpl.dart - speedzcode advance AI for lightning fast development

import '../../../../core/utils/typedef.dart';
import '../../domain/entity/login_entity.dart';
import '../../domain/entity/login_param.dart';
import '../source/login_ds.dart';
import '../../domain/repository/login_rp.dart';

class LoginRpl implements LoginRp {
  final LoginDs _dataSource;
  
  LoginRpl(this._dataSource);

}