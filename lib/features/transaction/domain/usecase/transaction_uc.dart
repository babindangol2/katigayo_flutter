
// transaction_uc.dart - speedzcode advance AI for lightning fast development
import '../../../../core/utils/base_util.dart';
import '../../../../core/utils/typedef.dart';
import '../entity/transaction_entity.dart';
import '../entity/transaction_param.dart';
import '../repository/transaction_rp.dart';

class TransactionUc extends BaseUseCase<TransactionEntity, TransactionParam> {
  final TransactionRp _repository;
  
  TransactionUc(this._repository);
  
  @override
  ResultFuture<TransactionEntity> call({required TransactionParam param}) {
    throw UnimplementedError();
  }
}