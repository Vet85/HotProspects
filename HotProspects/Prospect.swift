//
//  File.swift
//  HotProspects
//
//  Created by Vitaliy Novichenko on 14.11.2025.
//

import SwiftData

@Model
class Prospect {
    var name: String
    var email: String
    var isContacted: Bool
    
    init(name: String, email: String, isContacted: Bool) {
        self.name = name
        self.email = email
        self.isContacted = isContacted
    }
}
