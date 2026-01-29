//
//  Restaurant.swift
//  FoodPin
//
//  Created by st4b on 09.01.26.
//
import SwiftUI
import Foundation

struct Restaurant : Identifiable{
    let id: UUID = UUID()
    var name: String
    var type: String
    var phone: String
    var image: String
    var priceLevel: Int
    var isFavorite: Bool = false
    var isCheckIn: Bool = false
}
