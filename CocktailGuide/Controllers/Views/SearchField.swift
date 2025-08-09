//
//  SearchField.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 05.08.2025.
//

import UIKit

class SearchField: UITextField {
    //MARK: - Lifecycle
    init() {
        super.init(frame: .zero)
        setupLayout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    //MARK: - Setup Layout
    func setupLayout() {
        self.layer.cornerRadius = 30
        self.backgroundColor = .lightGray
        self.font = .systemFont(ofSize: 14)
        self.tintColor = .black
        self.attributedPlaceholder = NSAttributedString(string: "Search coctail", attributes: [NSAttributedString.Key.foregroundColor: UIColor.black.withAlphaComponent(0.5)])
        let imageView = UIImageView(frame: CGRect(x: 20, y: 2, width: 20, height: 20))
        imageView.image = UIImage(systemName: "magnifyingglass")?.withRenderingMode(.alwaysOriginal).withTintColor(UIColor.black.withAlphaComponent(0.5))
        let leftPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 20 + 20 + 10, height: 22))
        leftPaddingView.addSubview(imageView)
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 30, height: self.frame.height))
        self.rightView = paddingView
        self.leftView = leftPaddingView
        self.leftViewMode = .always
        self.rightViewMode = .always
    }
    
}
