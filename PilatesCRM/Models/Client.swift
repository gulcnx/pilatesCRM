//
//  Client.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 30.03.2026.
//

import Foundation
import SwiftData

@Model
final class Client {
    var name: String
    var phone: String
    var membershipType: String
    var totalSessions: Int
    var usedSessions: Int
    var enrollmentDate: Date
    
    @Relationship(deleteRule: .cascade, inverse: \Session.client)
    var sessions: [Session]? = []
    
    @Relationship(deleteRule: .cascade, inverse: \Measurement.client)
    var measurements: [Measurement]? = []
    
    init(name: String, phone: String, membershipType: String, totalSessions: Int = 10, usedSessions: Int = 0, enrollmentDate: Date = Date()) {
        self.name = name
        self.phone = phone
        self.membershipType = membershipType
        self.totalSessions = totalSessions
        self.usedSessions = usedSessions
        self.enrollmentDate = enrollmentDate
    }
}
