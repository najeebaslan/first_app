//
//  HomeImageHeaderView.swift
//  first_app
//
//  Created by najeeb on 21/08/2025.
//

import SwiftUI
struct HomeImageHeaderView: View {
    var body: some View {
      
        ZStack {
            Image("listImage4")
                .resizable()
                .aspectRatio(16/9,contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            LinearGradient(
                
                gradient: Gradient(colors: [.black,.black]),
                startPoint: UnitPoint.topTrailing,
                endPoint: UnitPoint.bottomLeading).opacity(0.3)
            
            VStack(alignment: .leading,spacing: 10) {
                Text("Trending".uppercased())
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))
                
                Text("Child - Friendly Resturants ")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                
                Text("Checking the network cables, modem, and router Reconnecting to Wi-Fi")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white.opacity(0.9))
                
                Spacer()
                
                HStack {
                    Spacer()
                    Button {
                      
                    } label: {
                        Text("SEE ALL")
                            .font(.callout)
                            .fontWeight(.bold)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                    }
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .foregroundStyle(.black)
                }
            }
            .padding()
        }
        .aspectRatio(16/9,contentMode: .fit).cornerRadius(10)

    }
}

#Preview {
    HomeView()
}
