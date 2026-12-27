# HiTechCloud AI Shield — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-ai-shield:0.1.0` (Java 17+).

```java
AiShieldClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_AI_SHIELD_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
