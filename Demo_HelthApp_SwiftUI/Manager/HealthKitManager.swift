//
//  HealthKitManager.swift
//  Demo_HelthApp_SwiftUI
//
//  Created by Pankaj Sawale on 07/06/26.
//

import Foundation
import HealthKit
import Combine

class HealthKitManager: ObservableObject {
    
    private let healthStore = HKHealthStore()
    
    @Published var steps: Int = 0
    
    func requestAuthorization() {
        guard HKHealthStore.isHealthDataAvailable(),
              let stepType = HKObjectType.quantityType(forIdentifier: .stepCount)
        else {
            return
        }
        
        healthStore.requestAuthorization(
            toShare: [],
            read: [stepType]
        ) { success, error in
            if success {
                self.fetchTodaysSteps()
            } else {
                print(error?.localizedDescription ?? "Authorization failed")
            }
        }
    }
    
    func fetchTodaysSteps() {
        guard let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount) else {
            return
        }
        
        let startOfDay = Calendar.current.startOfDay(for: Date())
        
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay,
                                                    end: Date(),
                                                    options: .strictStartDate)
        
        let query = HKStatisticsQuery(
            quantityType: stepType,
            quantitySamplePredicate: predicate,
            options: .cumulativeSum
        ) { _, result, error in
            
            let count = Int(
                result?.sumQuantity()?
                    .doubleValue(for: HKUnit.count()) ?? 0
            )
            
            DispatchQueue.main.async {
                self.steps = count
            }
        }
        healthStore.execute(query)
    }
}
