import SwiftUI

// Imagen remota del producto con AsyncImage (clase 9).
// AsyncImage descarga la imagen sola; con "phase" se decide qué mostrar en cada momento.
struct ProductImage: View {
    let product: Product
    var height: CGFloat = 120

    var body: some View {
        AsyncImage(url: product.imageURL) { phase in
            switch phase {
            case .empty:
                // Mientras descarga (o si no hay URL)
                if product.imageURL == nil {
                    placeholder(systemImage: "photo")
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
            case .failure:
                // Si falla la descarga (sin internet, URL rota...)
                placeholder(systemImage: "wifi.slash")
            @unknown default:
                placeholder(systemImage: "photo")
            }
        }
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
