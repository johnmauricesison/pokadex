//
//  UserProfile.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//


import Foundation

struct UserProfile: Identifiable, Codable {
    var id: String?
    var fullName: String
    var username: String
    var bio: String
    var location: String
    var website: String
    var phone: String
    var updatedAt: Date

    init(
        id: String? = nil,
        fullName: String = "",
        username: String = "",
        bio: String = "",
        location: String = "",
        website: String = "",
        phone: String = "",
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.fullName = fullName
        self.username = username
        self.bio = bio
        self.location = location
        self.website = website
        self.phone = phone
        self.updatedAt = updatedAt
    }
}
