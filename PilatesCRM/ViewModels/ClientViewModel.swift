//
//  ClientViewModel.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 27.04.2026.
//

import Foundation
import SwiftData
import SwiftUI

@Observable 
class ClientViewModel {
    
    // Yeni Danışan Ekle
    func addClient(context: ModelContext, name: String, phone: String, membershipType: String, totalSessions: Int) {
        let newClient = Client(name: name, phone: phone, membershipType: membershipType, totalSessions: totalSessions)
        context.insert(newClient)
    }
    
    // Danışan Silme
    func deleteClient(context: ModelContext, client: Client) {
        context.delete(client)
    }
    
    // Derse Tamamlandı, Seans Düşme
    func addSession(context: ModelContext, to client: Client, sessionType: String) {
        if client.usedSessions < client.totalSessions {
            let newSession = Session(type: sessionType)
            client.sessions?.append(newSession)
            client.usedSessions += 1
        }
    }
}
