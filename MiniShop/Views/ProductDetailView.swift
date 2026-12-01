import SwiftUI

struct ProductDetailView: View {
    let product: Product
    // No es @State: el ViewModel lo creó la cuadrícula y aquí solo se usa.
    let viewModel: ProductGridViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(systemName: product.symbol)
                    .font(.system(size: 96))
                    .foregroundStyle(product.category.color)
                    .frame(maxWidth: .infinity)

                Text(product.formattedPrice)
                    .font(.title.bold())

                Text(product.details)

                // TODO 6: Agrega un botón "Agregar a favoritos" / "Quitar de favoritos".
                // - Al tocarlo llama a `viewModel.toggleFavorite(product)`.
                // - Para el texto, pregunta `viewModel.isFavorite(product)`:
                //   `product` es una COPIA (struct) y no cambia; el valor actual está en el ViewModel.
                // - Usa `.buttonStyle(.borderedProminent)`.
            }
            .padding()
        }
        .navigationTitle(product.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(product: SampleProducts.all[0], viewModel: ProductGridViewModel())
    }
}
