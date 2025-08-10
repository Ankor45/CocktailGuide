//
//  MainViewModel.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import Foundation

enum BasicIngredients: String, CaseIterable {
    case vodka = "vodka"
    case rum = "rum"
    case gin = "gin"
    case whiskey = "whiskey"
    case tequila = "tequila"
    case martini = "martini"
    case liqueur = "liqueur"
    case brandy = "brandy"
}

class MainViewModel {
    //MARK: - Properties
    var callBack: (() -> Void)?
    let basicIngredientsList = BasicIngredients.allCases.self
    private(set) var cocktails = [Cocktail]() {
        didSet {
            callBack?()
        }
    }
    
    //MARK: - Lifecycle
    init() {}
    
    //MARK: - Methods
    public func fetchCoctails(_ query: String = "") {
        APICaller.shared.getCocktailRecipes(with: query) { [weak self] cocktails in
            self?.cocktails = cocktails
        }
    }
}


