import SwiftUI

// La "celda" de la cuadrícula: una vista pequeña y reutilizable.
struct ProductCard: View {
    let product: Product

    var body: some View {
        // TODO 3: Diseña la tarjeta.
        // - Un `VStack(alignment: .leading, spacing: 8)` con:
        //   1. `RoundedRectangle(cornerRadius: 16)` relleno con `product.category.color.gradient`,
        //      de 120 pt de alto, y encima (`.overlay`) el ícono `Image(systemName: product.symbol)`.
        //   2. El nombre con `.font(.headline)` y `.lineLimit(2, reservesSpace: true)`.
        //   3. El precio `product.formattedPrice` en gris (`.secondary`).
        //
        // TODO 7: Si `product.isFavorite`, muestra un corazón (`heart.fill`) en la esquina
        // superior derecha de la imagen con `.overlay(alignment: .topTrailing)`.
        VStack(alignment: .leading) {
            Text(product.name)
            Text(product.formattedPrice)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ProductCard(product: SampleProducts.all[0])
        .frame(width: 170)
        .padding()
}
