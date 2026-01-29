//
//  BasicImageRow.swift
//  FoodPin
//
//  Created by st4b on 16.01.26.
//
import SwiftUI

struct BasicImageRow: View {
    var restaurant: Restaurant
    var body: some View {
        HStack{
            Image(restaurant.image)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .cornerRadius(10)
            VStack{
                HStack{
                    Text(restaurant.name)
                        .bold()
                    Spacer()
                    if (restaurant.isCheckIn){
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Color.green)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    if (restaurant.isFavorite){
                        Image(systemName: "star.fill")
                            .foregroundColor(Color.yellow)
                    }
                }
                HStack{
                    Text(restaurant.type)
                        .foregroundColor(Color.gray)
                    Spacer()
                }
                HStack{
                    Text(restaurant.phone)
                        .foregroundColor(Color.gray)
                    Spacer()
                    ForEach(1 ..< restaurant.priceLevel + 1, id: \.self){ i in
                        Image(systemName: "eurosign.circle.fill")
                            .foregroundColor(Color.orange)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                }
            }
            .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
        }
        .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
    }
}

#Preview {
    BasicImageRow(restaurant: Restaurant(name: "Cafe Deadend", type: "Coffee & Tea Shop", phone: "232-923423", image: "cafedeadend", priceLevel: 3, isFavorite: true, isCheckIn: true))
}
