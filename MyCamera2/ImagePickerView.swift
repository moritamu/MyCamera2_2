//
//  ImagePickerView.swift
//  MyCamera2
//
//  Created by MsMacM on 2025/11/04.
//

import SwiftUI

struct ImagePickerView: UIViewControllerRepresentable {
    @Binding var isShowSheet: Bool
    @Binding var captureImage: UIImage?
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePickerView
        init(_ parent: ImagePickerView) {
            self.parent = parent
        }
        //撮影が終わったときに呼ばれるdelegate
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let originalImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                parent.captureImage = originalImage
            }
            //Sheetを閉じる
            parent.isShowSheet.toggle()
        }
        //キャンセルボタンが押されたときのdelegate
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            //Sheetを閉じる
            parent.isShowSheet.toggle()
        }
    } //Coordonator
    func makeCoordinator() -> Coordinator {
        Coordinator(self)//インスタンス作成
    }
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let myImagePickerController = UIImagePickerController()
        myImagePickerController.sourceType = .camera
        myImagePickerController.delegate = context.coordinator
        return myImagePickerController
    }//makeUIViewController
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {
    }
}//ImagePickerView

#Preview {
//    ImagePickerView()
}
