//
//  FullImageRow.swift
//  FoodPin
//
//  Created by st4b on 16.01.26.
//
import SwiftUI

struct FullImageRow: View {
    var restaurant: Restaurant
    var body: some View {
        ZStack{
            Image(restaurant.image)
                .frame(width:350, height: 250)
                .brightness(-0.1)
                .cornerRadius(20)
            VStack{
                Spacer()
                HStack{
                    Text(restaurant.name)
                        .bold()
                        .font(Font.largeTitle)
                        .colorInvert()
                    Spacer()
                    if (restaurant.isCheckIn){
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Color.green)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    if (restaurant.isFavorite){
                        Image(systemName: "star.fill")
                            .foregroundColor(Color.white)
                            .background(Color.yellow)
                            .clipShape(Circle())
                            
                    }


                }
                Spacer()
                HStack{
                    Spacer()
                    Text(restaurant.type)
                        .foregroundColor(.white)
                }
                HStack{
                    ForEach(1 ..< restaurant.priceLevel + 1, id: \.self){ i in
                        Image(systemName: "eurosign.circle.fill")
                            .foregroundColor(Color.orange)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    Spacer()
                    Text(restaurant.phone)
                        .foregroundColor(.white)
                }
                Spacer()
            }
            .padding(10)
        }
        .frame(width: 350, height: 250)
    }
}

#Preview{
    FullImageRow(restaurant: Restaurant(name: "Cafe Deadend", type: "Coffee & Tea Shop", phone: "232-923423", image: "cafedeadend", priceLevel: 3, isFavorite: true, isCheckIn: true))
}
