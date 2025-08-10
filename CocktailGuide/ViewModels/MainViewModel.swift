//
//  MainViewModel.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import Foundation



class MainViewModel {
    //MARK: - Properties
    var callBack: (() -> Void)?
    let basicIngredientsList = BasicIngredients.allCases.self
    private(set) var infoCase: InfoCases = .welcome
    private(set) var cocktails = [Cocktail]() {
        didSet {
            callBack?()
        }
    }
    
    //MARK: - Lifecycle
    init() {}
    
    //MARK: - Methods
    public func fetchCoctails(_ query: String) {
        APICaller.shared.getCocktailRecipes(with: query) { [weak self] cocktails in
            self?.cocktails = cocktails
            if cocktails.isEmpty {
                self?.infoCase = .wrongQuery
            }
        }
    }
}

//MARK: - Enums
extension MainViewModel {
    enum BasicIngredients: String, CaseIterable {
        case vodka = "vodka"
        case rum = "rum"
        case gin = "gin"
        case whiskey = "whiskey"
        case tequila = "tequila"
        case martini = "martini"
        case brandy = "brandy"
    }
    enum InfoCases: String {
        case welcome = "What do you want to drink today?"
        case wrongQuery = "Oops, we found nothing! Please try searching differently"
    }
}
