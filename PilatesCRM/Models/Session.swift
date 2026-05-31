//
//  Session.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 27.04.2026.
//

import Foundation
import SwiftData

@Model
final class Session {
    var date: Date
    var type: String
    var notes: String
    
    var client: Client?
    
    init(date: Date = Date(), type: String = "Reformer", notes: String = "") {
        self.date = date
        self.type = type
        self.notes = notes
    }
}
