//
//  GradientBackgroundView.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 10.08.2025.
//

import UIKit

class GradientBackgroundView: UIView {
    //MARK: - Layers
    private let gradientLayer = CAGradientLayer()
    private let gradientTopLayer = CAGradientLayer()
    //MARK: - Lifecycle
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradientLayer()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        updateGradientFrames()
    }
    //MARK: - Setup Layout
    private func setupGradientLayer() {
        layer.addSublayer(gradientLayer)
        layer.addSublayer(gradientTopLayer)
        gradientLayer.colors = [
            UIColor.systemPink.withAlphaComponent(0.6).cgColor,
            UIColor.systemBlue.withAlphaComponent(0.6).cgColor,
            UIColor.systemIndigo.withAlphaComponent(0.6).cgColor,
        ]
        gradientLayer.type = .radial
        gradientTopLayer.colors = [
            UIColor.green.withAlphaComponent(0.6).cgColor,
            UIColor.clear.cgColor,
            UIColor.systemMint.withAlphaComponent(0.6).cgColor,
        ]
        gradientTopLayer.type = .radial
        updateGradientFrames()
    }
    private func updateGradientFrames() {
        gradientLayer.frame = bounds
        gradientLayer.startPoint = CGPoint(x: -2, y: 0.35)
        gradientLayer.endPoint = CGPoint(x: 7, y: 1.25)
        
        gradientTopLayer.frame = bounds
        gradientTopLayer.startPoint = CGPoint(x: 0.9, y: 0)
        gradientTopLayer.endPoint = CGPoint(x: -0.5, y: 1.2)
    }
}
