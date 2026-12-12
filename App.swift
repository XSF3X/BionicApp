import SwiftUI

@main struct BionicApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.system(size: 64))
                Text("تم الربط بنجاح").font(.title)
            }
            .padding()
        }
    }
}
