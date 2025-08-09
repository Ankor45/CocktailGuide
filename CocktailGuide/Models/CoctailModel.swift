//
//  CoctailModel.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import Foundation

struct Cocktail: Codable {
    let ingredients: [String]
    let instructions: String
    let name: String
}
