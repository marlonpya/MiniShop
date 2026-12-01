import SwiftUI

struct ProductDetailView: View {
    let product: Product
    // No es @State: el ViewModel lo creó la cuadrícula y aquí solo se usa.
    let viewModel: ProductGridViewModel

    // Se consulta al ViewModel para tener el valor actualizado.
    private var isFavorite: Bool { viewModel.isFavorite(product) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                RoundedRectangle(cornerRadius: 24)
                    .fill(product.category.color.gradient)
                    .frame(height: 240)
                    .overlay {
                        Image(systemName: product.symbol)
                            .font(.system(size: 96))
                            .foregroundStyle(.white)
                    }

                Text(product.category.title.uppercased())
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(product.formattedPrice)
                    .font(.title.bold())

                Text(product.details)

                Button {
                    viewModel.toggleFavorite(product)
                } label: {
                    Label(isFavorite ? "Quitar de favoritos" : "Agregar a favoritos",
                          systemImage: isFavorite ? "heart.slash" : "heart")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(isFavorite ? .gray : .pink)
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
