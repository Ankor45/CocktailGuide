//
//  IngredientCell.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 08.08.2025.
//

import UIKit

class IngredientCell: UICollectionViewCell {
    //MARK: - Properties
    static let identifier = "IngredientCell"
    
    //MARK: - UI Components
    private let ingredientLabel = UILabel()
    
    //MARK: - Lifecycle
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        ingredientLabel.text = nil
    }
    
    //MARK: - Methods
    func configure(with ingredient: String) {
        ingredientLabel.text = ingredient.capitalized
    }
    
    //MARK: - Setup Layout
    private func setupCell() {
        contentView.backgroundColor = .clear
        contentView.layer.cornerRadius = 20
        setupIngredientLabel()
    }
    private func setupIngredientLabel() {
        contentView.addSubview(ingredientLabel)
        ingredientLabel.font = .systemFont(ofSize: 18)
        ingredientLabel.textColor = .black
        ingredientLabel.textAlignment = .left
        ingredientLabel.adjustsFontSizeToFitWidth = true
        ingredientLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            ingredientLabel.topAnchor.constraint(equalTo: contentView.topAnchor),
            ingredientLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            ingredientLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 3),
            ingredientLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -3)
        ])
    }
}
