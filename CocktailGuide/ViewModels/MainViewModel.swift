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
    private(set) var coctails = [Coctail]() {
        didSet {
            callBack?()
        }
    }
    
    //MARK: - Lifecycle
    init() {
       fetchCoctails()
    }
    
    //MARK: - Methods
    public func fetchCoctails(_ query: String = "Vodka") {
        APICaller.shared.getCocktailRecipes(with: query) { [weak self] coctails in
            self?.coctails = coctails
        }
    }
}
