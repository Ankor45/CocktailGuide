//
//  FastIngredientCell.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 09.08.2025.
//

import UIKit

class FastIngredientCell: UICollectionViewCell {
    //MARK: - Properties
    static let identifier = "FastIngredientCell"
    
    //MARK: - UI Components
    private let ingredientLabel = UILabel()
    private let whiteView = UIView()
    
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
        setupIngredientLabel()
        setupWhiteView()
    }
    private func setupWhiteView() {
        contentView.addSubview(whiteView)
        whiteView.backgroundColor = .systemGray6
        whiteView.layer.cornerRadius = 18
        whiteView.layer.transform = CATransform3DMakeRotation(-CGFloat.pi / 4, 2, 0, 1)
        whiteView.layer.shadowColor = UIColor.green.cgColor
        whiteView.layer.shadowRadius = 6
        whiteView.layer.shadowOpacity = 0.9
        whiteView.layer.shadowOffset = .init(width: 0, height: 0)
        whiteView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            whiteView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            whiteView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            whiteView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            whiteView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    private func setupIngredientLabel() {
        whiteView.addSubview(ingredientLabel)
        ingredientLabel.font = .systemFont(ofSize: 20)
        ingredientLabel.textColor = .black
        ingredientLabel.textAlignment = .center
        ingredientLabel.layer.cornerRadius = 10
        ingredientLabel.adjustsFontSizeToFitWidth = true
        ingredientLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            ingredientLabel.centerXAnchor.constraint(equalTo: whiteView.centerXAnchor),
            ingredientLabel.centerYAnchor.constraint(equalTo: whiteView.centerYAnchor)
        ])
    }
}
