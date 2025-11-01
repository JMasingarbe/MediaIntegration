//
//  MultiPhotosView.swift
//  PhotoTest
//
//  Created by JulietteM on 25/10/2025.
//

import SwiftUI
import PhotosUI //  <- On importe PhotosUI pour avoir la view PhotosPicker

struct MultiPhotosView: View {
    
    @State private var selectedItems = [PhotosPickerItem]() //FIXME: Tableau d'Items qui contient les photos sélectionnées depuis la galerie en tant que PhotosPickerItem
    
    @State private var selectedImages = [Image]() //FIXME: Tableau d'Images qui contiendra les photos sélectionnées en tant que type Image, donc lisible par SwiftUI
    
    
    let columns: [GridItem] = [
        GridItem(.fixed(166)),
        GridItem(.fixed(166))
    ]


    var body: some View {
        
        NavigationStack {
            ScrollView {
                
                VStack {
                    LazyVGrid(columns: columns) {
                        
                        ForEach(0..<selectedImages.count, id: \.self) { index in
                            //FIXME: On définit la range avec le nombre d'Images, et l'index du tableau et aussi l'id
                            
                                selectedImages[index]
                            //FIXME: Image du tableau selectedImages dont l'index = numéro de la boucle en cours
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 150, height: 225)
                                    .cornerRadius(12)
                                    .padding()
                                
                        }
                        
                        
                        PhotosPicker(selection: $selectedItems, matching: .images) {
                            // Dans selection: on bind la variable(tableau) qui va stocker la sélection, et matching: permet de filtrer ce qui est sélectionnable, ici des images avec .images
                            
                            
                            /// Apparence du "bouton" qui ouvre la galerie, il change si des photos sont sélectionnées
                            ZStack {
                                
                                if selectedItems.isEmpty == true {
                                    Rectangle()
                                        .frame(width: 150, height: 225)
                                        .cornerRadius(12)
                                        .foregroundStyle(.gray.opacity(0.3))
                                    
                                    Image(systemName: "plus")
                                        .font(.largeTitle.bold())
                                        .foregroundStyle(.black)
                                } else {
                                    Rectangle()
                                        .frame(width: 150, height: 225)
                                        .cornerRadius(12)
                                        .foregroundStyle(.gray.opacity(0.3))
                                    
                                    VStack {
                                        Text("Modifier la sélection")
                                            .font(.title3)
                                            .foregroundStyle(.black)
                                        
                                        Image(systemName: "plus")
                                            .font(.title3.bold())
                                            .foregroundStyle(.black)
                                            .padding(6)
                                    }
                                }
                            }
                            .padding()
                            
                        }
                    }
                    
                    
                    /// Exemple de description
                    Text("Voici ce que j'ai vu aujourd'hui lors de ma sortie ! C'était trop beau 🌸")
                        .padding(8)
                        .background(.gray.opacity(0.1))
                        .cornerRadius(6)
                        .padding(16)
                    
                }
                .onChange(of: selectedItems) {
                    // Quand selectedItems change
                    
                                Task { // Tâche asynchrone : le reste du code marche peut importe l'état de la Task
                                    
                                    selectedImages.removeAll() //FIXME: On vide le tableau selectedImages

                                    for item in selectedItems {
                                        
                                        if let image = try? await item.loadTransferable(type: Image.self) {
                                            // if let image = try? => try? étant une optionelle, if let exécutera les { code } si image = try? n'est pas nil
                                            // try? => permet d'essayer le code et s'il ne fonctionne pas (ex: fichier corrompu) renvoie un nil, il évite donc les erreurs
                                            // await => avec Task{} ce code est asynchrone, await permet d'attendre que cette ligne soit exécuté avant de continuer le code dans Task
                                            // item.loadTransferable(type: Image.self) => converti chaque photos sélectionnées de PhotosPickerItem à Image
                                            
                                            
                                            selectedImages.append(image)
                                            //FIXME: On re-remplit le tableau selectedImages avec les nouvelles images
                                        }
                                        
                                    //FIXME:  Résumé : On essaie de convertir et charger chaque photos sélectionnées en Image, si ça marche on l'ajoute au tableau selectedImages, sinon on ignore la photo et on passe à la suivante
                                        
                                    }
                                }
                            }
                
                .navigationTitle("Créer un post")
            }
        }
    }
}

#Preview {
    MultiPhotosView()
}
