//
//  Models.swift
//  Football-Score-App
//
//  Created by Kinjalk Bajpai on 13/09/25.
//

import Foundation

struct LeagueResponse: Codable {
    let leagues: [League]
}

struct League: Codable {
    let name: String
    let ccode: String
    let matches: [Match]
}

struct Match: Codable, Identifiable {
    let id: Int
    let home: Team
    let away: Team
}

struct Team: Codable {
    let name: String
}
