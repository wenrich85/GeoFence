//
//  GeoFenceScreen.swift
//  GeoFenceClass
//
//  Created by Wendell Richards on 2/7/26.
//

import SwiftUI

struct GeoFenceScreen: View{
    @StateObject private var vm = GeoFenceViewModel()
    
    
    var body: some View{
        VStack(spacing:20){
            Text("GeoFence Reminder")
                .font(.title2).bold()
            
            Text(vm.statusText)
            Text(vm.lastEvent)
                .font(.footnote)
            
            HStack{
                Button("Request Permissions"){
                    vm.requestPermissions()
                }
                .buttonStyle(.borderedProminent)
                Button("Start"){vm.startGeo()}
                    .buttonStyle(.bordered)
                
                Button("Stop"){vm.stopGeo()}
                    .buttonStyle(.borderedProminent)
            }
            
            Button("Clear log"){vm.clearLogs()}
            
            List(vm.events){
                event in
                
                VStack(alignment:.leading){
                    Text(event.message)
                    Text(event.date.formatted(date: .abbreviated, time: .standard))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
                
        }
    }
}

#Preview {
    GeoFenceScreen()
}
