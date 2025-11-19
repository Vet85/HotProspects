//
//  MeView.swift
//  HotProspects
//
//  Created by Vitaliy Novichenko on 13.11.2025.
//

import CoreImage.CIFilterBuiltins
import SwiftUI

struct MeView: View {
    @AppStorage("name") private var name = "vet"
    @AppStorage("email") private var email = "you@yoursite.com"
    @State private var qrCode = UIImage()
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()// наш текущий фильтр
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                    .textContentType(.name)
                    .font(.title)
                TextField("Email address", text: $email)
                    .textContentType(.emailAddress)
                Image(uiImage: qrCode)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .contextMenu {
                        // в конфиг нужно добавить Privacy - Photo library additions Usage Description
                        ShareLink(item: Image(uiImage: qrCode).interpolation(.none), preview: SharePreview("My QR Code", image: Image(uiImage: qrCode)))
                    }
                    
            }
            .navigationTitle("Your code")
            .onAppear(perform: updateCode)
            .onChange(of: name, updateCode)
            .onChange(of: email, updateCode)
        }
    }
    //генерирует QR Код из строки
    func generateQrCode(from string: String) -> UIImage {
        // String -> Data -> CIImage - > CGImage -> UIImage все что делает эта функция
        filter.message = Data(string.utf8)
        
        if let outputImage = filter.outputImage {
            if let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgImage)
                
            }
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
    func updateCode() {
        qrCode = generateQrCode(from: "\(name)\n\(email)")
    }
}

#Preview {
    MeView()
}
