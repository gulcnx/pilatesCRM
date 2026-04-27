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
    var membershipType: String // "10'lu Mat", "20'li Reformer" vb.
    var totalSessions: Int     // Toplam paket hakkı
    var usedSessions: Int      // Kullanılan ders sayısı
    var enrollmentDate: Date
    
    // İlişkiler (Relationship): Bir danışan silindiğinde tüm seansları ve ölçümleri de (cascade) silinsin.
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
