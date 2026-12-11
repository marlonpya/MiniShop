import SwiftUI

// La "celda" de la cuadrícula: una vista pequeña y reutilizable.
struct ProductCard: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Imagen remota (AsyncImage) con el favorito encima
            ProductImage(product: product)
                .overlay(alignment: .topTrailing) {
                    if product.isFavorite {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.pink)
                            .padding(10)
                    }
                }

            Text(product.name)
                .font(.headline)
                .lineLimit(2, reservesSpace: true)   // todas las tarjetas con la misma altura

            Text(product.formattedPrice)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ProductCard(product: SampleProducts.all[0])
        .frame(width: 170)
        .padding()
}
