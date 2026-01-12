//
//  UserModel.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//
import Foundation

struct User: Codable, Identifiable, Hashable {
    var id: Int
    var name: String?
    var username: String?
    var email: String?
    var phone: String?
    var address: Address?
}

struct Address: Codable, Hashable {
    var city: String?
    var zipcode: String?
}
