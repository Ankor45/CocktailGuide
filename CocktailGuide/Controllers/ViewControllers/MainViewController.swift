//
//  MainViewController.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import UIKit

class MainViewController: UIViewController {
    //MARK: - Properties
    private let viewModel = MainViewModel()
    
    //MARK: - UI Components
    private let searchField = SearchField()
    private let searchButton = UIButton()
    private lazy var fastIngredientCollectionView = UICollectionView()
    private lazy var cocktailCollectionView = UICollectionView()
    
    //MARK: - Lifecycle
    override func loadView() {
        super.loadView()
        let gradientView = GradientBackgroundView()
        view.addSubview(gradientView)
        gradientView.frame = view.bounds
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setupLayout()
        
        viewModel.callBack = { [weak self] in
            DispatchQueue.main.async {
                self?.cocktailCollectionView.reloadData()
            }
        }
    }
    
    //MARK: - Methods
    private func fetchCoctailsList(with text: String) {
        viewModel.fetchCoctails(text)
        viewModel.callBack = { [weak self] in
            DispatchQueue.main.async {
                self?.cocktailCollectionView.reloadData()
            }
        }
    }
    
    //MARK: - Setup Layout
    private func setupLayout() {
        setupSearchField()
        setupSearchButton()
        setupCocktailCollectionView()
        setupFastIngredientCollectionView()
    }
    private func setupSearchField() {
        view.addSubview(searchField)
        searchField.delegate = self
        searchField.clearsOnBeginEditing = true
        searchField.layer.shadowColor = UIColor.systemPink.cgColor
        searchField.layer.shadowOpacity = 1
        searchField.layer.shadowRadius = 10
        searchField.layer.shadowOffset = .init(width: 0, height: 0)
        searchField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            searchField.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            searchField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            searchField.widthAnchor.constraint(equalToConstant: view.frame.width * 0.8),
            searchField.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    private func createHorizontalLayout() -> UICollectionViewLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 100, height: 60)
        
        return layout
    }
    
    private func setupFastIngredientCollectionView() {
        fastIngredientCollectionView = UICollectionView(frame: .zero, collectionViewLayout: createHorizontalLayout())
        view.addSubview(fastIngredientCollectionView)
        fastIngredientCollectionView.tag = 0
        fastIngredientCollectionView.backgroundColor = .clear
        fastIngredientCollectionView.showsVerticalScrollIndicator = false
        fastIngredientCollectionView.showsHorizontalScrollIndicator = false
        fastIngredientCollectionView.delegate = self
        fastIngredientCollectionView.dataSource = self
        fastIngredientCollectionView.register(FastIngredientCell.self, forCellWithReuseIdentifier: FastIngredientCell.identifier)
        fastIngredientCollectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            fastIngredientCollectionView.topAnchor.constraint(equalTo: searchField.bottomAnchor, constant: 20),
            fastIngredientCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            fastIngredientCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            fastIngredientCollectionView.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    private func setupSearchButton() {
        view.addSubview(searchButton)
        searchButton.backgroundColor = .systemGray6
        searchButton.layer.shadowColor = UIColor.purple.cgColor
        searchButton.layer.shadowOpacity = 1
        searchButton.layer.shadowRadius = 10
        searchButton.layer.shadowOffset = .init(width: 0, height: 0)
        searchButton.layer.cornerRadius = 20
        searchButton.alpha = 0
        searchButton.setTitle("Find cocktails", for: .normal)
        searchButton.setTitleColor(.black, for: .normal)
        searchButton.addAction(UIAction(handler: { [weak self] _ in
            let text = self?.searchField.text ?? ""
            self?.fetchCoctailsList(with: text)
            self?.searchField.endEditing(true)
        }), for: .touchUpInside)
        searchButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            searchButton.topAnchor.constraint(equalTo: searchField.bottomAnchor, constant: 25),
            searchButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            searchButton.widthAnchor.constraint(equalToConstant: view.frame.width / 2.5),
            searchButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    private func createCompositionalLayout() -> UICollectionViewLayout {
        let spacing: CGFloat = 8
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: spacing, leading: spacing, bottom: spacing, trailing: spacing)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.9),
            heightDimension: .fractionalHeight(0.9))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuousGroupLeadingBoundary
        
        let layout = UICollectionViewCompositionalLayout(section: section)
        
        return layout
    }
    private func setupCocktailCollectionView() {
        cocktailCollectionView = UICollectionView(frame: .zero, collectionViewLayout: createCompositionalLayout())
        view.addSubview(cocktailCollectionView)
        cocktailCollectionView.tag = 1
        cocktailCollectionView.backgroundColor = .clear
        cocktailCollectionView.showsVerticalScrollIndicator = false
        cocktailCollectionView.showsHorizontalScrollIndicator = false
        cocktailCollectionView.delegate = self
        cocktailCollectionView.dataSource = self
        cocktailCollectionView.register(CocktailCell.self, forCellWithReuseIdentifier: CocktailCell.identifier)
        cocktailCollectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            cocktailCollectionView.topAnchor.constraint(equalTo: searchButton.bottomAnchor, constant: 20),
            cocktailCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cocktailCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cocktailCollectionView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor, constant: -20)
        ])
    }
}

//MARK: - TextField Delegate
extension MainViewController: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        UIView.animate(withDuration: 0.3) {
            self.searchButton.alpha = 1
            self.fastIngredientCollectionView.alpha = 0
        }
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        UIView.animate(withDuration: 0.3) {
            self.searchButton.alpha = 0
            self.fastIngredientCollectionView.alpha = 1
        }
    }
}

//MARK: - CollectionView Delegate and DataSource
extension MainViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView.tag {
        case 0:
            return viewModel.basicIngredientsList.count
        case 1:
            return viewModel.cocktails.count
        default:
            return 0
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView.tag {
        case 0:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FastIngredientCell.identifier, for: indexPath) as! FastIngredientCell
            let ingredient = viewModel.basicIngredientsList[indexPath.row]
            cell.configure(with: ingredient.rawValue)
            
            return cell
        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CocktailCell.identifier, for: indexPath) as! CocktailCell
            let cocktail = viewModel.cocktails[indexPath.row]
            cell.configure(with: cocktail)
            
            return cell
        default:
            return UICollectionViewCell()
        }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard collectionView.tag == 0 else { return }
        let query = viewModel.basicIngredientsList[indexPath.row]
        
        fetchCoctailsList(with: query.rawValue)
    }
}
