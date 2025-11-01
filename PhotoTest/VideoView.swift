//
//  VideoView.swift
//  PhotoTest
//
//  Created by JulietteM on 25/10/2025.
//

import AVKit        //FIXME: <- On importe AVKit pour avoir VideoPlayer (affiche le lecteur vidéo) et AVPlayer (lit la vidéo)
import PhotosUI     // <- Ici aussi on va utiliser PhotosPicker
import SwiftUI



struct Movie: Transferable { //FIXME: La struct Movie fonctionne avec un URL, et Transferable fait le lien (importer/exporter) entre PhotosPicker et SwiftUI
    
    let url: URL //FIXME: Une constante de type URL qui va stocker l'url de la vidéo

    
    static var transferRepresentation: some TransferRepresentation {
        //FIXME: static indique que la var est attachée à Movie et qu'elle est déjà accessible
        //FIXME: !!! transferRepresentation est une propriété calculée car elle se déclenche dès elle est utilisée, et elle exécute ce qu'il y a à l'intérieur des acolades
        //FIXME: some TransferRepresentation sert juste à préciser que le fichier est tranférable
        
        
        FileRepresentation(contentType: .movie) { movie in
            //FIXME: On indique que le ficher vidéo est un .movie, un type venant de PhotosPicker
            
            SentTransferredFile(movie.url) //FIXME: On précise qu'on prend l'url du fichier envoyé
            
        } importing: { received in
            //FIXME: !!! Quand le fichier vidéo est reçu il est éphémère avec PhotosPicker. Donc on le copie en local et on lui attribu un nouvel url, pour le moment on l'attribue à received
            
            
            let copy = URL.documentsDirectory.appending(path: "movie.mp4")
            //FIXME: !!! copy va stocker le chemin de l'emplacement local du fichier. URL.documentsDirectory permet d'aller dans le dossier Documents de l'appli.
            //FIXME: .appending(path: "movie.mp4") on y ajoute le nom du fichier
                // Ici c'est fixe avec le String, mais ce n'est pas une bonne pratique

            
            if FileManager.default.fileExists(atPath: copy.path()) {
                // On vérifie si un fichier avec le même nom existe
                
                try FileManager.default.removeItem(at: copy)
                // Si oui on le supprime
            }

            
            try FileManager.default.copyItem(at: received.file, to: copy)
            //FIXME: !!! On essaye de copier le fichier temporaire (attribué à received) à l'emplacement de copy
            return Self.init(url: copy)
            //FIXME: On initialise (init) l'url de copy qui est attribué à Self (se réfère à Movie). Donc on retourne Movie avec pour url le chemin de copy
        }
    }
}
// Notre vidéo est sécurisée localement et on sait où la trouver


struct VideoView: View { /// Notre vue commence ici
    
    enum LoadState {
        case unknown, loading, loaded(Movie), failed
    }
    //FIXME: LoadState servira a décrire tous les états possibles du chargement de la vidéo
    ///(inexistant, en charge, chargé et contenue dans Movie, erreur)

    @State private var selectedItem: PhotosPickerItem?
    // Variable qui contient la vidéo sélectionée depuis la galerie en tant que PhotoPickerItem, peut être nil si aucune vidéo est sélectionnée
    
    @State private var loadState = LoadState.unknown
    //FIXME: Variable qui contient l'état du chargement, par défaut inexistant

    var body: some View {
        
        VStack {
            
            // Le switch va changer la vue selon l'état de chargement
            switch loadState {
                
            case .unknown:
                EmptyView()
                
            case .loading:
                ProgressView()
                
            case .loaded(let movie):
                let player = AVPlayer(url: movie.url)
                    //FIXME: Dans la constante player on affecte : AVPlayer
                    //FIXME: AVPlayer gère la lecture de la vidéo (lecture, pause, etc), on lui donne l'url local de notre vidéo
                
                ZStack {
                    Rectangle() /// pour la compréhension visuelle
                        .frame(width: 395, height: 227)
                        .foregroundStyle(.blue)
                    
                    VideoPlayer(player: player)
                    //FIXME: La View, VideoPlayer, gère l'apparence du lecteur et on lui donne un player qui va gérer la vidéo comme AVPlayer
                    // C'est un vue spéciale son comportement diffère, donc avancez à tatons
                    
                        .scaledToFill() 
                        .frame(width: 385, height: 217) // Du même ratio que la vidéo pour l'afficher au mieux
                        .clipped() /// On coupe ce qui dépace de la frame
                        .onAppear {
                            player.play()
                        // Quand la vidéo apparaît on la joue
                        }
                }
                
            case .failed:
                Text("Import failed")
            }
            
            
            PhotosPicker(selection: $selectedItem, matching: .videos) {
                // Dans selection: on bind la variable qui va stocker la vidéo séléctionnée en Item, et matching: permet de filtrer ce qui est sélectionnable, ici des vidéos avec .videos
                
                /// Apparence du "bouton"
                Text("Choisi ta vidéo !")
                    .font(.title2.bold())
                    .foregroundStyle(.black)
                    .padding(12)
                    .background(.yellow)
                    .cornerRadius(24)
                    .padding()
            }
        }
        .onChange(of: selectedItem) {
            // Quand selectedItem change
            
            Task { // Tâche asynchrone : le reste du code marche peut importe l'état de la Task
                
                do {
                    //FIXME: On préviens que ce code peut faire une erreur
                    
                    loadState = .loading
                    // loadState est en cours de chargement en attendant la fin de la tâche

                    if let movie = try await selectedItem?.loadTransferable(type: Movie.self) {
                        loadState = .loaded(movie)
                    } else {
                        loadState = .failed
                    }
                    //FIXME: Résumé : On essaie de convertir et charger la vidéo sélectionnée en Movie, si ça marche on l'attribut à movie, et on met à jour loadState en chargé (.loaded(movie)) ; si ça a échoué, le loadState passe en .failed
                    
                } catch {
                    //FIXME: Si do retourne une erreur met loadState en .failed
                    loadState = .failed
                }
            }
        }

    }
}



#Preview {
    VideoView()
}
