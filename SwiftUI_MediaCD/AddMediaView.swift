//
//  AddMediaView.swift
//  SwiftUI_MediaCD
//
//  Created by Pedro Iperti on 1/8/25.
//

import SwiftUI
import PhotosUI

struct AddMediaView: View {
    
    @Environment(\.managedObjectContext) private var moc
    @Environment(\.dismiss) private var dismiss
    
    @State private var item: PhotosPickerItem?
    @State private var imageData : Data?
    @State private var nombre : String = ""
    @State private var detalles : String = ""
    
    var body: some View {
        NavigationStack{
            Form{
                PhotosPicker(selection: self.$item, matching: .images, label:{
                    if let data = self.imageData, let uiImage = UIImage(data: data) {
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
                TextField("Nombre: ",text: self.$nombre)
                TextField("Detalles: ", text: self.$detalles)
                Button("Save"){
                    withAnimation(.smooth){
                        save()
                    }
                }
            }.navigationTitle("Agregar Media")
                .task(id: item) {
                    if let data = try! await item?.loadTransferable(type: Data.self){
                        withAnimation(.smooth){
                            self.imageData = data
                        }
                        
                    }
                }
        }
    }
    
    func save(){
        let nuevo = Medias(context: self.moc)
        nuevo.nombre = self.nombre
        nuevo.detalles = self.detalles
        nuevo.imageData = self.imageData
        nuevo.fecha = Date()
        nuevo.id = UUID()
        
        try! self.moc.save()
        dismiss()
    }
    
    
}

#Preview {
    AddMediaView()
}
