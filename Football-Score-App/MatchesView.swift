//
//  MatchesView.swift
//  Football-Score-App
//
//  Created by Kinjalk Bajpai on 13/09/25.
//

import SwiftUI

struct MatchesView: View {
    @EnvironmentObject var apiService: ApiService
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Premier league matches")
                .font(.headline)
                .padding(.bottom, 5)
            
            if apiService.matches.isEmpty {
                Text("Loading...")
                    .foregroundColor(.gray)
            } else {
                List(apiService.matches) {match in
                    HStack {
                        Text(match.home.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text("vs")
                            .foregroundColor(.gray)
                        Text(match.away.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .font(.body)
                }
                .frame(minHeight: 200)
            }
        }
.padding()
        .onAppear{
            apiService.fetchMatches()
        }
}
}

