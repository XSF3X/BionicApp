import SwiftUI

@main struct BionicApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .frame(width: 64, height: 64)
                Text("تم الربط بنجاح").font(.title)
            }
        }
    }
}
