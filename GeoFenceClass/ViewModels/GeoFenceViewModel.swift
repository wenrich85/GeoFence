//
//  GeoFenceViewModel.swift
//  GeoFenceClass
//
//  Created by Wendell Richards on 2/7/26.
//

import Foundation
import CoreLocation
import Combine

class GeoFenceViewModel: ObservableObject{
    @Published var statusText : String = "Not Started"
    @Published var lastEvent : String = "No Event Recorded Yet"
    @Published var events: [GeoFenceModel] = []
    
    // GeoFence instance
    private let service: GeoFenceService
    
    // "Event listener" -> Our publisher(Publish changes)
    private var cancellables: Set<AnyCancellable> = []
    
    init(service: GeoFenceService = GeoFenceService()) {
        self.service = service
        bindService()
    }
    
    func bindService(){
        service.$statusText
            .receive(on: DispatchQueue.main)
            .assign(to: &$statusText)
        
        service.$lastEventText
            .receive(on: DispatchQueue.main)
            .sink{ [weak self] eventText in
                guard let self else { return }
                
                self.lastEvent = eventText
                if eventText != "No Events yet" {
                    self.events.insert(GeoFenceModel(message: eventText), at: 0)
                }
                
            }.store(in: &cancellables)
    }
    
    func requestPermissions(){
        service.requestPermissions()
    }
    
    func startGeo(){
        let center:CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 32.708333, longitude: -117.155722)
        let radius:CLLocationDistance = 2000
        service.startGeoFence(center: center, radius: radius, id: "School")
    }
    
    func stopGeo(){
        service.stopGeoFence(id: "School")
    }
    
    func clearLogs(){
        events.removeAll()
    }
    
}
