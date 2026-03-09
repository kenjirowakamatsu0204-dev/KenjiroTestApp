import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    
    /// セッション開始ごとにランダムに選ぶ候補の visitorId 一覧
    private let visitorIds: [String] = [
        "kenjiro.wakamatsu@pendoooo.io",
        "visitor01@example.com",
        "visitor02@example.com",
        "visitor03@example.com",
        "visitor04@example.com"
    ]
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI2OTU1MTllNjk1OWY1ODQwNmU0YTNiYTBjMjc2NDViZGU1YjA4ZTE2MTVjZmRmMGE3ZDA0YjI0MTU1NGYzMDYzOGJkZThhMzI1YWYyNzVlOTUyMmE0MzYyNjdiZjZjZDhkMDk2Nzk1ZmFiYjI1MTQwZDc2NjhmZDdhZDFlYTVjZGUwMTdkOWQ5YmVkZmE1M2VkMzdlMzQyZWRlMGYzNDI1NWU2NDNmZjBjNDFhYTA1MDcyZTU5ZGJiZmJkZTgzNzM2YTk1ODcyZTkwN2FlMDg0M2U2ZTIzNThiNmUwNmQxY2RmY2E1N2VkMDhmNzcwMDlmMmQ0MmU3Y2E0ZGI4YjRkOGEzYWI2NThkY2Y3YTI1ZjhiYmU2NzM4NTUwM2E0NDcuNzQwZmFkZTY5YmFjZjVjOWI5OWZmMDk2Yzg1OGM2ZmMuYmYwMTA2NWFiYjJjNWI1Y2JkMWE5YWFiZWY1NzI2ZTAzNjA3ODFkYWE2YzliYTVjOGY1M2U2MTAwN2NjZmVjZCJ9.B9sr4X31meOylbOnnSlUfNuVrWVbl9QwZGxpQw6UEGAXfdVOCRa_rjXnZaWHAEpZ3f0gicMrH4yBqmGtN-AwsAqifvQlwfc9KMPh22UZlmYtpcT1d6q_0Pf93XHtlFX_sn0MMRwjpeV3HwM4-6RCaUApAyGY8ppG-pn9cEZbDkk")
        startRandomPendoSession()
        // 他の初期化処理があればここに追加
        return true
    }
    
    /// visitorId を候補からランダムに選んでセッションを開始
    private func startRandomPendoSession() {
        guard let visitorId = visitorIds.randomElement() else { return }
        
        let accountId = "defaultAccount"
        let visitorData: [String: AnyHashable] = [:]
        let accountData: [String: AnyHashable] = [:]
        
        PendoManager.shared().startSession(
            visitorId,
            accountId: accountId,
            visitorData: visitorData,
            accountData: accountData
        )
    }
    

    func application(_ app: UIApplication,open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if url.scheme?.range(of: "pendo") != nil {
            PendoManager.shared().initWith(url)
            return true
        }
        // your code here...
        return true
    }
}
