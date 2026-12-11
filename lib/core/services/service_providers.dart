import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/repositories/repository_providers.dart';
import 'theory_service.dart';

final Provider<TheoryService> theoryServiceProvider = Provider<TheoryService>(
  (Ref ref) => TheoryService(ref.watch(theoryRepositoryProvider)),
);
