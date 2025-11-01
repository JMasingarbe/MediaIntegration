//
//  OnePhotoView.swift
//  PhotoTest
//
//  Created by JulietteM on 26/10/2025.
//

import SwiftUI
import PhotosUI //FIXME: <- On importe PhotosUI pour utiliser PhotosPicker

struct OnePhotoView: View {
    
    @State private var selectedItem: PhotosPickerItem? //FIXME: Variable qui contient la photo sélectionée depuis la galerie en tant que PhotoPickerItem, peut être nil si aucune photo est sélectionnée
    
    @State private var selectedImage: Image? //FIXME: Variable qui contiendra la photo sélectionée en tant qu'Image, peut être nil si aucune photo est sélectionnée
    
    
    var body: some View {
        
        NavigationStack {
            
            ScrollView {
                
                VStack {
                       
                    //FIXME: Si une photo est sélectionnée affiche la, sinon affiche l'emplacement vide
                    if let image = selectedImage {
                        
                        ZStack(alignment: .topTrailing) {
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 150, height: 225)
                                .cornerRadius(12)
                                .padding()

                        }
                            
                    } else { /// Apparence de l'emplacement vide
                        
                        ZStack {
                            Rectangle()
                                .frame(width: 150, height: 225)
                                .cornerRadius(12)
                                .foregroundStyle(.gray.opacity(0.3))
                        }
                        .padding()
                    }
                        
                        PhotosPicker(selection: $selectedItem, matching: .images) {
                            //FIXME: Dans selection: on bind la variable qui va stocker la photo en Item, et matching: permet de filtrer ce qui est sélectionnable, ici des images avec .images
                            
                            /// Apparence du "bouton"
                            if selectedImage != nil {
                                
                                Text("Changer la photo")
                                    .foregroundStyle(.black)
                                    .padding(6)
                                    .background(.gray.opacity(0.3))
                                    .cornerRadius(6)
                                
                            } else {
                                
                                Text("Ajoute une photo")
                                    .foregroundStyle(.black)
                                    .padding(6)
                                    .background(.gray.opacity(0.3))
                                    .cornerRadius(6)
                            }
                        }
                    
                    
                    /// Exemple de description
                    Text("Voici ce que j'ai vu aujourd'hui lors de ma sortie ! C'était trop beau 🌸")
                        .padding(8)
                        .background(.gray.opacity(0.1))
                        .cornerRadius(6)
                        .padding(16)
                    
                }
                .onChange(of: selectedItem) {
                    //FIXME: Quand selectedItem change
                    
                    Task { //FIXME: Tâche asynchrone : le reste du code marche peut importe l'état de la Task
                        
                        if let image = try? await selectedItem?.loadTransferable(type: Image.self) {
                            //FIXME: if let image = try? => try? étant une optionelle, if let exécutera le { code } si image = try? n'est pas nil
                            //FIXME: try? => permet d'essayer le code et s'il ne fonctionne pas (ex: fichier corrompu) renvoie un nil, il protège donc des erreurs
                            //FIXME: await => avec Task{} ce code est asynchrone, await permet d'attendre que cette ligne soit exécuté avant de continuer le code dans Task
                            //FIXME: selectedItem?.loadTransferable(type: Image.self) => converti la photo sélectionnée de PhotosPickerItem à Image
                                                        
                            selectedImage = image
                        } else {
                            
                            print("Chargement échoué")
                        }
                        
                    //FIXME: Résumé : On essaie de convertir et charger la photo sélectionnée en Image, si ça marche on l'ajoute à la variable selectedImage, sinon on ignore la photo print qu'il a eu une erreur
                    }
                }
                
                .navigationTitle("Créer un post")
            }
        }
    }
}

#Preview {
    OnePhotoView()
}
