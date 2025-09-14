//
//  ApiService.swift
//  Football-Score-App
//
//  Created by Kinjalk Bajpai on 13/09/25.
//

import Foundation

class ApiService: ObservableObject {
    @Published var matches: [Match] = []
    
    func fetchMatches() {
        
        let apiBaseUrl = ProcessInfo.processInfo.environment["API_BASE_URL"] ?? "error"
        
        print(apiBaseUrl)
        
        guard let url = URL(
            string:  "\(apiBaseUrl)?date=20250914&timezone=Asia%2FCalcutta&ccode3=IND"
        ) else {return }
        
        print(url)
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "GET"

        // Required headers from your cURL
        request.setValue("application/json", forHTTPHeaderField: "accept")
        request.setValue(
            ProcessInfo.processInfo.environment["USER_AGENT"],
            forHTTPHeaderField: "user-agent"
        )
        request.setValue(
            ProcessInfo.processInfo.environment["COOKIE"],
            forHTTPHeaderField: "cookie"
        )
        request.setValue(
            ProcessInfo.processInfo.environment["X_MAS"],
            forHTTPHeaderField: "x-mas"
        )
        
        let task = URLSession.shared.dataTask(with: request) { data, _, error in
            if let data = data {
                do {
                    let response = try JSONDecoder().decode(LeagueResponse.self, from: data)
                    
                    if let premierLeague = response.leagues.first(where: {
                        $0.name == "Premier League" && $0.ccode == "ENG"
                    }) {
                        DispatchQueue.main.async {
                            self.matches = premierLeague.matches
                        }
                    } else {
                        print("Premier league not found in API response.")
                    }
                } catch {
                    print("Decoding error:", error)
                    if let raw = String(data: data, encoding: .utf8) {
                        print("Raw response:", raw)
                    }
                }
            } else if let error = error {
                print("Network error:", error)
            }
        }
        task.resume()
    }
}
