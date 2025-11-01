//
//  NavigationView.swift
//  PhotoTest
//
//  Created by Apprenant 79 on 30/10/2025.
//

import SwiftUI

struct NavigationView: View {
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink {
                    OnePhotoView()
                } label: {
                    Text("Photo unique")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                        .padding(12)
                        .background(.cyan)
                        .cornerRadius(18)
                        .padding(8)
                }
                
                NavigationLink {
                    MultiPhotosView()
                } label: {
                    Text("Photos multiple")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                        .padding(12)
                        .background(.cyan)
                        .cornerRadius(18)
                        .padding(8)
                }
                
                NavigationLink {
                    VideoView()
                } label: {
                    Text("Vidéo")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                        .padding(12)
                        .background(.cyan)
                        .cornerRadius(18)
                        .padding(8)
                }
                
            }
            .navigationTitle("Intégrer un Média local")
        }
    }
}

#Preview {
    NavigationView()
}
