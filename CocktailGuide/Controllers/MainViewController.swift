//
//  MainViewController.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import UIKit

class MainViewController: UIViewController {
    //MARK: - Properties
    let viewModel = MainViewModel()
    
    //MARK: - UI Components
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .red
        viewModel.callBack = { [weak self] in
            DispatchQueue.main.async {
                self?.viewModel.coctails.forEach{ print($0.name)}
            }
        }
    }
    
    //MARK: - Methods
    
    //MARK: - Setup Layout
}

//MARK: - ... Delegate and DataSource
