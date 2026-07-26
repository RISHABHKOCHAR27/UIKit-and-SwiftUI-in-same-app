//
//  ImagePicker.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 26/07/26.
//

import SwiftUI
import UIKit
//Wraps UIKit's UIImagePickerController so SwiftUI can present it
//UIViewControllerRepresentable - make a UIKit view controller usavble in SwiftUI.
//Coordinator is how a UIKit delegate talks back to the SwiftUI struct.
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var imageData: Data?
    @Environment(\.dismiss) private var dismiss
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator /* Why not picker.delegate = self? coz ImagePicker is a struct buy UIKit expects UIImagePickerControllerDelegate which is an Obj C protocol by classes.
          That's where Coordinator comes in the picture, Coordinator is a class which confirms to the UIImagePickerControllerDelegate */
        //fall back to galleryt
        picker.sourceType = UIImagePickerController.isSourceTypeAvailable(.camera) ? .camera : .photoLibrary
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker
        init(parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.imageData = image.jpegData(compressionQuality: 0.7)
            }
            parent.dismiss()
        }
    }
}
