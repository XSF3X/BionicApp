import SwiftUI
import CoreLocation

@main struct GPSProApp: App {
    @State private var latitude = ""
    @State private var longitude = ""
    
    let locationManager = CLLocationManager()
    
    init() {
        locationManager.requestWhenInUseAuthorization()
        locationManager.delegate = self
    }
    
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 8) {
                TextField("Latitude", text: $latitude)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                TextField("Longitude", text: $longitude)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Button(action: {
                    if let lat = Double(latitude), let lon = Double(longitude) {
                        locationManager.setMockLocations([CLLocation(coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon), altitude: 0, horizontalAccuracy: kCLLocationAccuracyBest, verticalAccuracy: kCLLocationAccuracyBest, timestamp: Date())])
                    }
                }) {
                    Text("Set Location")
                        .font(.title3)
                }
                .frame(height: 64)
                .foregroundColor(.white)
                .background(Color.green)
                .cornerRadius(10)
            }
            .padding()
        }
    }
}

extension GPSProApp: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        // Handle permission changes if needed
    }
}
