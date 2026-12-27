// Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_ai_shield/hitechcloud_ai_shield.dart';

Future<void> main() async {
  final client = AiShield();
  try {
    final result = await client.models.listModels();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
