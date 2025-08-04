//
//  UpdateMediaView.swift
//  SwiftUI_MediaCD
//
//  Created by Pedro Iperti on 4/8/25.
//

import SwiftUI
import PhotosUI

struct UpdateMediaView: View {
    
    @ObservedObject var actualizar: Medias
    @State private var item: PhotosPickerItem?
    
    var body: some View {
        Form{
            PhotosPicker(selection: self.$item, matching: .images, label:{
                if let data = actualizar.imageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                    
                } else {
                    Image(systemName: "photo.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
            })
            TextField("Nombre: ",text: self.$actualizar.nombre)
            TextField("Detalles: ", text: self.$actualizar.detalles)
            
        }.navigationTitle("Actualizar Media")
            .task(id: item) {
                if let data = try! await item?.loadTransferable(type: Data.self){
                    withAnimation(.smooth){
                        self.actualizar.imageData = data
                    }
                    
                }
            }
        }
    func save() {
        
    }
}


#Preview {
    UpdateMediaView(actualizar: Medias())
}
