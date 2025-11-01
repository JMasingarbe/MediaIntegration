//
//  Addionnel.swift
//  PhotoTest
//
//  Created by JulietteM on 29/10/2025.
//


            //FIXME: ----- Sur les photos -----

// Lien montrant l'utilisation de PhotosPicker pour les photos https://www.hackingwithswift.com/quick-start/swiftui/how-to-let-users-select-pictures-using-photospicker

// Doc Apple sur PhotosUI https://developer.apple.com/documentation/photosui

// Doc Apple sur les matching https://developer.apple.com/documentation/photosui/phpickerfilter-swift.struct/bursts

// matching -> .images, .videos, .screenshots, .panoramas, .bursts
    // On peut aussi être plus précis : .not(.videos) -> exclut les vidéos
        // .any(of: [.images, .videos, .not(.screenshots)]) -> les images et vidéos sont acceptées, mais pas les screenshots






            //FIXME: ----- Sur les Vidéos -----

// Lien pour le code de PhotosPicker et AVKit pour les vidéos https://www.hackingwithswift.com/quick-start/swiftui/how-to-let-users-import-videos-using-photospicker

//FIXME: Vidéo avec sous-titres sur le fonctionnement de base d'AVKit https://www.youtube.com/watch?v=BGYxU4W8SGY

// Doc Apple pour l'AVPlayer https://developer.apple.com/documentation/AVFoundation/AVPlayer

// Comment rendre chaque fichier vidéo unique
    // let copy = URL.documentsDirectory.appending(path: UUID().uuidString + ".mp4")
        // ici le nom du fichier sera unique UUID(), que l'on met en String .uuidString, et ajoute le .mp4


// Apperçu d'un CustomVideoPlayer via une question sur un forum (utilisation d'un GeometryReader) https://stackoverflow.com/questions/74364092/custom-swiftui-video-player-with-controls-hidden-except-fullscreen
