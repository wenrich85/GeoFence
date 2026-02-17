//
//  GeoFenceService.swift
//  CeoFenceClass
//
//  Created by Wendell Richards on 2/7/26.
//

import Foundation
import CoreLocation
import Combine

class GeoFenceService: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    @Published var statusText: String = "Not Started"
    @Published var lastEventText: String = "No events yet"
    
    private let manager = CLLocationManager()
    
    override init() {
        super.init( )
        manager.delegate = self
    }
    
    func requestPermissions(){
        manager.requestAlwaysAuthorization()
    }
    
    // lat and lon = CLLocationCoordinate2D
    // radius in meters == CLLocationDistance
    // id == name of the saved point
    func startGeoFence(center: CLLocationCoordinate2D, radius: CLLocationDistance, id: String){
        guard CLLocationManager.isMonitoringAvailable(for: CLCircularRegion.self) else {
            statusText = "Geofencing not available on this device"
            return
        }
    
        // Create Region
        let region = CLCircularRegion(center: center, radius: radius, identifier: id)
        region.notifyOnEntry = true
        region.notifyOnExit = true
        
        manager.startMonitoring(for: region)
        statusText = "Monitoring: \(id)"
        
    }
    
    func stopGeoFence(id: String){
        for region in manager.monitoredRegions where region.identifier == id {
            manager.stopMonitoring(for: region)
        }
        statusText = "Not Monitoring: \(id)"
    }
    
    //MARK: - Delegat functions -> CoreFunctions
    
    // Start watiching regions
    func locationManager(_ manager: CLLocationManager, didStartMonitoringFor region: CLRegion) {
        lastEventText = "Did start monitoring \(region.identifier)"
    }
    
    func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
        lastEventText = "🚪 Entered \(region.identifier)"
    }
    
    func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
        lastEventText = "🚪 Exited \(region.identifier)"
    }
    
    //When something fails
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        lastEventText = "Error: \(error.localizedDescription)"
    }
    
    //Handle permission changes
   func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
       switch manager.authorizationStatus {
       case .notDetermined: statusText = "Permission: Not Determind"
       case .authorizedAlways: statusText = "Permission: Authorized Always"
       case .authorizedWhenInUse: statusText = "Permission: Authorized When In Use"
       case .denied: statusText = "Permission: Denied"
       case .restricted: statusText = "Permission: Restricted"
       @unknown default: statusText = "Permission: Unknown"
           
       }
   }
    
}
