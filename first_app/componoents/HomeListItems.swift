//
//  HomeListItems.swift
//  first_app
//
//  Created by najeeb on 21/08/2025.
//

import SwiftUI


struct ListItemsView: View {
    let foodItems = [
           FoodItemsModel(name: "Pizza", title: "Italian Pizza", image: "listImage1", rate: 4.5, size: 2.3),
           FoodItemsModel(name: "Burger", title: "Classic Burger", image: "listImage2", rate: 4.2, size: 1.8),
           FoodItemsModel(name: "Sushi", title: "Japanese Sushi", image: "listImage5", rate: 4.8, size: 3.1),
           FoodItemsModel(name: "Pasta", title: "Creamy Pasta", image: "listImage4", rate: 4.3, size: 2.5),
           FoodItemsModel(name: "Salad", title: "Fresh Salad", image: "listImage3", rate: 4.0, size: 0.8)
       ]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(foodItems, id: \.id) { data in
                    ItemsFoodView(foodModel: data)
                }
            }
        }
    }
}
struct ItemsFoodView: View {
    let foodModel: FoodItemsModel
    
    var body: some View {
        HStack {
            Image(foodModel.image)
                .resizable()
                .cornerRadius(10)
                .frame(width: 100, height: 100)
               
            
            VStack(alignment: .leading, spacing: 4) {
                Text(foodModel.name)
                    .font(.headline)
                
                Text(foodModel.title)
                    .font(.subheadline)
                    .foregroundColor(.gray).padding(.bottom,10)
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text("\(foodModel.rate, specifier: "%.1f")")
                }
                .font(.caption).fontWeight(.bold)
                .padding(.vertical,4).padding(.horizontal,6)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
            }.padding(.horizontal,10)
            
            Spacer()
            
            VStack(alignment: .trailing ) {
                Image(systemName: "heart.fill")
                    .frame(width: 30,height: 30)
                    .foregroundColor(.gray)
                    .overlay(Circle().stroke(Color.gray, lineWidth: 1)
                    ).padding(.bottom,10)
                
                Text("\(foodModel.size, specifier: "%.1f") km")
                    .font(.caption).fontWeight(.bold)
                    .padding(.vertical,4).padding(.horizontal,6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
            }
        }
    }
}
struct FoodItemsModel: Identifiable {
    let id = UUID()
    let name: String
    let title: String
    let image: String
    let rate: Double
    let size: Double
}

#Preview {
    HomeView()
}
