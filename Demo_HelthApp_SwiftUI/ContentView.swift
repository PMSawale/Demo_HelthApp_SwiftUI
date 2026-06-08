//
//  ContentView.swift
//  Demo_HelthApp_SwiftUI
//
//  Created by Pankaj Sawale on 07/06/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var healthKitManager = HealthKitManager()
    var body: some View {
        VStack {
            Text("Todays Steps")
                .font(.title)
            Text("\(healthKitManager.steps)")
                .font(.system(size: 40, weight: .bold))
            
            Button("Refresh Steps"){
                healthKitManager.fetchTodaysSteps()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onAppear {
            healthKitManager.requestAuthorization()
        }
    }
}

#Preview {
    ContentView()
}
