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
    private(set) var cocktails = [Cocktail(ingredients: ["pivo","vodkajkljl jlkjjjjjjjj ljljljljljl","kola","rom","buratino","vinchik","burbon","egg","lemonchela","vodka","kola","rom","buratino","vinchik","burbon","egg","lemonchelahjhkhkhkhkh"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino", "kola","rom","buratino","vinchik","burbon","egg"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
                                  Cocktail(ingredients: ["pivo","vodka","kola","rom","buratino"], instructions: "Ebash vse v kuchy", name: "test on the beach"),
    ] {
        didSet {
            callBack?()
        }
    }
    
    //MARK: - Lifecycle
    init() {
        //       fetchCoctails()
    }
    
    //MARK: - Methods
    public func fetchCoctails(_ query: String = "") {
        APICaller.shared.getCocktailRecipes(with: query) { [weak self] cocktails in
            self?.cocktails = cocktails
        }
    }
}
