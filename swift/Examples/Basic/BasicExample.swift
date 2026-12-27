// Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY.
// Run: swift run HiTechCloudAiShieldExample
import Foundation
import HiTechCloudAiShield

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try AiShield()
            let result = try await client.models.listModels()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
