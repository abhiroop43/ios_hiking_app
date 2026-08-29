//
//  Hike.swift
//  Hiking App
//
//  Created by Abhiroop Santra on 29/08/2026.
//

import Foundation

struct Hike: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let photo: String
    let distance: Double
    let visited: Bool
    let description: String
}
