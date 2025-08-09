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
    private lazy var collectionView = UICollectionView()
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupLayout()
        view.backgroundColor = .red
        
        viewModel.callBack = { [weak self] in
            DispatchQueue.main.async {
                
                self?.viewModel.cocktails.forEach{ print($0.name)}
                self?.collectionView.reloadData()
            }
        }
    }
    
    //MARK: - Methods
    private func serchButtonPressed(with text: String) {
        viewModel.fetchCoctails(text)
        viewModel.callBack = { [weak self] in
            DispatchQueue.main.async {
                self?.viewModel.cocktails.forEach{ print($0.name)}
                self?.collectionView.reloadData()
            }
        }
    }
    
    //MARK: - Setup Layout
    private func setupLayout() {
        setupSearchField()
        setupSearchButton()
        setupCollectionView()
    }
    private func setupSearchField() {
        view.addSubview(searchField)
        searchField.delegate = self
        searchField.clearsOnBeginEditing = true
        searchField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            searchField.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            searchField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            searchField.widthAnchor.constraint(equalToConstant: view.frame.width * 0.8),
            searchField.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    private func setupSearchButton() {
        view.addSubview(searchButton)
        searchButton.backgroundColor = .systemBlue
        searchButton.layer.cornerRadius = 20
        searchButton.alpha = 0
        searchButton.setTitle("Find coctail", for: .normal)
        searchButton.addAction(UIAction(handler: { [weak self] _ in
            let text = self?.searchField.text ?? ""
            self?.serchButtonPressed(with: text)
            self?.searchField.endEditing(true)
        }), for: .touchUpInside)
        searchButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            searchButton.topAnchor.constraint(equalTo: searchField.bottomAnchor, constant: 10),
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
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: createCompositionalLayout())
        view.addSubview(collectionView)
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(CocktailCell.self, forCellWithReuseIdentifier: CocktailCell.identifier)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: searchField.bottomAnchor, constant: 100),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor, constant: -20)
        ])
    }
}

//MARK: - TextField Delegate
extension MainViewController: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        UIView.animate(withDuration: 0.3) {
            self.searchButton.alpha = 1
        }
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        UIView.animate(withDuration: 0.3) {
            self.searchButton.alpha = 0
        }
    }
}

//MARK: - CollectionView Delegate and DataSource
extension MainViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.cocktails.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CocktailCell.identifier, for: indexPath) as! CocktailCell
        let cocktail = viewModel.cocktails[indexPath.row]
        cell.configure(with: cocktail)
        
        return cell
    }
}
