//
//  APICaller.swift
//  CocktailGuide
//
//  Created by Andrei Kovryzhenko on 04.08.2025.
//

import Foundation

class APICaller {
    static let shared = APICaller()
    
    public func getCocktailRecipes(with query: String,completion: @escaping ([Cocktail]) -> Void) {
        guard let parameter = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://api.api-ninjas.com/v1/cocktail?name="+parameter) else { return }
        var request = URLRequest(url: url)
        request.setValue("k+l2XvfXNWxG0VMElEKIlA==Q1ixZzODrS3WIeZp", forHTTPHeaderField: "X-Api-Key")
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let jsonData = try JSONDecoder().decode([Cocktail].self, from: data)
                completion(jsonData)
            }
            catch {
                print("Error: \(error)")
                completion([])
            }
        }.resume()
    }
}
