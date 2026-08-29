//
//  ContentView.swift
//  Hiking App
//
//  Created by Abhiroop Santra on 29/08/2026.
//

import SwiftUI

struct ContentView: View {
    let hikes = [
        Hike(name: "Hemwick Charnel Trail", photo: "hem", distance: 13, visited: false, description: "A moody forest path that winds through towering pines and mossy stone outcrops. Expect misty mornings, the distant call of loons, and a final overlook that drops your jaw as the valley opens beneath you."),
        Hike(name: "Salusbury Lake View", photo: "sal", distance: 8, visited: false, description: "A gentle climb along the lakeshore with glassy water to your left and wildflowers at your feet. Pack a picnic—there’s a sun-warmed granite perch at mile 4 that’s perfect for lunch and loonsong."),
        Hike(name: "Tomazzine Coast Line", photo: "tom", distance: 11, visited: false, description: "A breezy seaside traverse over driftwood-strewn beaches and wind-sculpted cliffs. Sea spray, gulls, and tide pools make every mile an adventure—stay for the sunset if you can.")
    ]
    var body: some View {
        NavigationStack {
            List(hikes) { hike in
                NavigationLink(value: hike) {
                    HikeCellView(hike: hike)
                }
            }.navigationTitle(Text("Hikes"))
                .navigationDestination(for: Hike.self) { hike in
                    HikeDetailScreen(hike: hike)
                }
        }
    }
}

#Preview {
    ContentView()
}

struct HikeCellView : View {
    let hike: Hike
    var body: some View {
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
