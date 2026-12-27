// Example (not a test): credentials come from HITECHCLOUD_AI_SHIELD_KEY.
package vn.hitechcloud.aishield;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        AiShieldClient client = AiShieldClient.fromEnvironment();
        try {
            System.out.println(client.models().listModels());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
