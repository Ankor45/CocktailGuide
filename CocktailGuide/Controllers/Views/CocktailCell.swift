//
//  CocktailCell.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 08.08.2025.
//

import UIKit

class CocktailCell: UICollectionViewCell {
    //MARK: - Properties
    static let identifier = "CocktailCell"
    private var ingredients = [String]()
    
    //MARK: - UI Components
    private let titleView = UIView()
    private let recipeView = UIView()
    private let ingredientsView = UIView()
    private let titleLabel = UILabel()
    private let recipeLabel = UILabel()
    private let ingredientsLabel = UILabel()
    private lazy var collectionView = UICollectionView()
    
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
        titleLabel.text = nil
        recipeLabel.text = nil
        ingredients = []
    }
    
    //MARK: - Methods
    func configure(with cocktail: Cocktail) {
        titleLabel.text = cocktail.name.capitalized
        recipeLabel.text = cocktail.instructions.capitalized
        ingredients = cocktail.ingredients
        collectionView.reloadData()
    }
    
    //MARK: - Setup Layout
    private func setupCell() {
        contentView.backgroundColor = .clear
        
        setupTitleView()
        setupTitleLabel()
        setupIngredientsView()
        setupCollectionView()
        setupRecipeView()
        setupRecipeLabel()
    }
    private func setupTitleView() {
        contentView.addSubview(titleView)
        titleView.backgroundColor = .systemGray6
        titleView.layer.cornerRadius = 20
        titleView.layer.shadowColor = UIColor.systemMint.cgColor
        titleView.layer.shadowRadius = 6
        titleView.layer.shadowOpacity = 0.9
        titleView.layer.shadowOffset = .init(width: 1.5, height: -3)
        titleView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            titleView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            titleView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            titleView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            titleView.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    private func setupTitleLabel() {
        titleView.addSubview(titleLabel)
        titleLabel.font = .systemFont(ofSize: 18)
        titleLabel.textColor = .black
        titleLabel.textAlignment = .center
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: titleView.topAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: titleView.bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: titleView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: titleView.trailingAnchor)
        ])
    }
    private func setupIngredientsView() {
        contentView.addSubview(ingredientsView)
        ingredientsView.backgroundColor = .systemGray6
        ingredientsView.layer.cornerRadius = 20
        ingredientsView.layer.shadowColor = UIColor.systemMint.cgColor
        ingredientsView.layer.shadowRadius = 6
        ingredientsView.layer.shadowOpacity = 0.9
        ingredientsView.layer.shadowOffset = .init(width: 0, height: 0)
        ingredientsView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            ingredientsView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            ingredientsView.topAnchor.constraint(equalTo: titleView.bottomAnchor, constant: 8),
            ingredientsView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            ingredientsView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            ingredientsView.bottomAnchor.constraint(equalTo: contentView.centerYAnchor, constant: contentView.frame.height / 6)
        ])
    }
    private func setupIngredientsLabel() {
        ingredientsView.addSubview(ingredientsLabel)
        ingredientsLabel.font = .systemFont(ofSize: 16)
        ingredientsLabel.adjustsFontSizeToFitWidth = true
        ingredientsLabel.textColor = .black
        ingredientsLabel.textAlignment = .left
        ingredientsLabel.numberOfLines = 0
        ingredientsLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            ingredientsLabel.topAnchor.constraint(equalTo: ingredientsView.topAnchor),
            ingredientsLabel.bottomAnchor.constraint(equalTo: ingredientsView.bottomAnchor),
            ingredientsLabel.leadingAnchor.constraint(equalTo: ingredientsView.leadingAnchor),
            ingredientsLabel.trailingAnchor.constraint(equalTo: ingredientsView.trailingAnchor)
        ])
    }
    private func setupRecipeView() {
        contentView.addSubview(recipeView)
        recipeView.backgroundColor = .systemGray6
        recipeView.layer.cornerRadius = 20
        recipeView.layer.shadowColor = UIColor.systemMint.cgColor
        recipeView.layer.shadowRadius = 6
        recipeView.layer.shadowOpacity = 0.9
        recipeView.layer.shadowOffset = .init(width: -1.5, height: 3)
        recipeView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            recipeView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            recipeView.topAnchor.constraint(equalTo: ingredientsView.bottomAnchor, constant: 8),
            recipeView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            recipeView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            recipeView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    private func setupRecipeLabel() {
        recipeView.addSubview(recipeLabel)
        recipeLabel.font = .systemFont(ofSize: 16)
        recipeLabel.adjustsFontSizeToFitWidth = true
        recipeLabel.textColor = .black
        recipeLabel.textAlignment = .center
        recipeLabel.numberOfLines = .zero
        recipeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            recipeLabel.topAnchor.constraint(equalTo: recipeView.topAnchor, constant: 6),
            recipeLabel.bottomAnchor.constraint(equalTo: recipeView.bottomAnchor, constant: -6),
            recipeLabel.leadingAnchor.constraint(equalTo: recipeView.leadingAnchor, constant: 18),
            recipeLabel.trailingAnchor.constraint(equalTo: recipeView.trailingAnchor, constant: -18)
        ])
    }
    private func createCompositionalLayout() -> UICollectionViewLayout {
        let spacing: CGFloat = 8
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(0.16))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = .init(top: spacing, leading: 2*spacing, bottom: spacing / 2, trailing: spacing)
        
        let layout = UICollectionViewCompositionalLayout(section: section)
       
        return layout
    }
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero,collectionViewLayout: createCompositionalLayout())
        ingredientsView.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.layer.cornerRadius = 20
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(IngredientCell.self, forCellWithReuseIdentifier: IngredientCell.identifier)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: ingredientsView.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: ingredientsView.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: ingredientsView.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: ingredientsView.bottomAnchor)
        ])
    }
}

//MARK: - CollectionView Delegate and DataSource
extension CocktailCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        ingredients.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: IngredientCell.identifier, for: indexPath) as! IngredientCell
        let ingredient = ingredients[indexPath.row]
        cell.configure(with: ingredient)
        
        return cell
    }
}
