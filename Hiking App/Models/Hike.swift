//
//  Hike.swift
//  Hiking App
//
//  Created by Abhiroop Santra on 29/08/2026.
//

import Foundation

struct Hike: Identifiable {
    let id = UUID()
    let name: String
    let photo: String
    let distance: Double
}
