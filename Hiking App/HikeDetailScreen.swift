//
//  HikeDetailScreen.swift
//  Hiking App
//
//  Created by Abhiroop Santra on 29/08/2026.
//

import SwiftUI

struct HikeDetailScreen: View {
    let hike: Hike
    @State private var zoomed: Bool = false
    @State private var userVisited: Bool = false
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(hike.photo)
                .resizable()
                .aspectRatio(contentMode: zoomed ? .fill : .fit)
                .onTapGesture {
                    withAnimation {
                        zoomed.toggle()
                    }
                }
            Text(hike.name)
                .font(.title)
            Text("Distance: \(hike.distance.formatted()) miles").font(Font.body.bold())
            Text(hike.description)
            Toggle(isOn: $userVisited, label: {Text(userVisited ? "Visited" : "Not Visited")})
            Spacer()
        }.padding(20)
        .navigationTitle(hike.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        HikeDetailScreen(hike: Hike(name: "Hemwick Charnel Trail", photo: "hem", distance: 13, visited: false, description: "A moody forest path that winds through towering pines and mossy stone outcrops. Expect misty mornings, the distant call of loons, and a final overlook that drops your jaw as the valley opens beneath you."))
    }
}
