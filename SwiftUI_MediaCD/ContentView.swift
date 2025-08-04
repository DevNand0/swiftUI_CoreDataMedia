//
//  ContentView.swift
//  SwiftUI_MediaCD
//
//  Created by Pedro Iperti on 31/7/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var moc

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Medias.fecha, ascending: true)],
        animation: .default)
    private var medias: FetchedResults<Medias>

    @State private var imageData: Data = .init(count:0)
    @State private var show : Bool = false
    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false){
                ForEach(self.medias) { media in
                    VStack{
                        NavigationLink(destination: UpdateMediaView(actualizar: media), label: {
                            //tocar la imagen para navegar a la vista
                            Image(uiImage: UIImage(data: media.imageData ?? self.imageData)!)
                                .resizable()
                                .frame(width: UIScreen.main.bounds.width - 24, height: 200)
                                .cornerRadius(12)
                                .shadow(radius: 4)
                        })
                        
                        HStack{
                            Text(media.nombre)
                                .font(.headline.bold())
                            Spacer()
                            Button(action:{
                                media.favorito.toggle()
                                try! self.moc.save()
                            }){
                                Image(systemName: media.favorito ? "heart.fill" : "heart")
                                    .foregroundStyle(media.favorito ? Color.red : .gray)
                            }
                        }
                        HStack{
                            Text(media.fecha ?? Date(), style: .date)
                            Text(media.fecha ?? Date(), style: .time)
                        }.font(.caption2)
                            .foregroundStyle(.gray)
                        Text(media.detalles)
                    }//vstack
                    .padding()
                    
                    
                }
            }//scrollView
            .navigationTitle("Medias")
            .toolbar {
                ToolbarItem{
                    Button(action:{
                        self.show.toggle()
                    }){
                        Image(systemName: "plus")
                    }
                }
                
            }
            .sheet(isPresented: self.$show, content: {
                AddMediaView()
            })
            
        }
        
    }

}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
