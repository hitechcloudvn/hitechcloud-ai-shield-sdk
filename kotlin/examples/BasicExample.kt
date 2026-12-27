// Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-ai-shield-kotlin:0.2.0.
package vn.hitechcloud.kotlin.aishield.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.aishield.ApiException
import vn.hitechcloud.kotlin.aishield.AiShield

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = AiShield()
        try {
            val result = client.models.listModels()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
