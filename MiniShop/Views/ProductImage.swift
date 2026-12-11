import SwiftUI

// Imagen del producto. En el TODO 5 se convierte en una imagen remota con AsyncImage.
struct ProductImage: View {
    let product: Product
    var height: CGFloat = 120

    var body: some View {
        // TODO 5: reemplaza el placeholder por la imagen remota con AsyncImage.
        //   AsyncImage(url: product.imageURL) { phase in
        //       switch phase {
        //       case .empty:            ProgressView()            // descargando
        //       case .success(let image): image.resizable().scaledToFit()
        //       case .failure:          placeholder(systemImage: "wifi.slash")
        //       @unknown default:       placeholder(systemImage: "photo")
        //       }
        //   }
        placeholder(systemImage: "photo")
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(product.category.color.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func placeholder(systemImage: String) -> some View {
        Image(systemName: systemImage)
            .font(.system(size: height / 3))
            .foregroundStyle(product.category.color)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ProductImage(product: SampleProducts.all[0])
        .frame(width: 170)
        .padding()
}
