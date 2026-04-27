//
//  Measurement.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 27.04.2026.
//

import Foundation
import SwiftData

@Model
final class Measurement {
    var date: Date
    var weight: Double
    var notes: String
    
    var client: Client?
    
    init(date: Date = Date(), weight: Double, notes: String = "") {
        self.date = date
        self.weight = weight
        self.notes = notes
    }
}
