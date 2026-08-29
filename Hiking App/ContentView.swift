//
//  ContentView.swift
//  Hiking App
//
//  Created by Abhiroop Santra on 29/08/2026.
//

import SwiftUI

struct ContentView: View {
    let hikes = [
        Hike(name: "Hemwick Charnel Trail", photo: "hem", distance: 13),
        Hike(name: "Salusbury Lake View", photo: "sal", distance: 8),
        Hike(name: "Tomazzine Coast Line", photo: "tom", distance: 11)
    ]
    var body: some View {
        List(hikes) { hike in
            HStack(alignment: .top) {
                Image(hike.photo)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    .frame(width: 100)
                VStack(alignment: .leading) {
                    Text(hike.name)
                    Text("\(hike.distance.formatted()) miles")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
