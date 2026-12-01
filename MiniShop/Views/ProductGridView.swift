import SwiftUI

struct ProductGridView: View {
    // La vista principal crea el ViewModel (una sola vez) y es su dueña.
    @State private var viewModel = ProductGridViewModel()

    // TODO 1: Define las columnas de la cuadrícula.
    // - Crea `private let columns` como un arreglo de `GridItem`.
    // - Empieza con columnas adaptables de al menos 160 pt: `.adaptive(minimum: 160)`.
    // - Luego prueba `.flexible()` (2 columnas) y `.fixed(110)` (3 columnas).

    var body: some View {
        NavigationStack {
            // TODO 2: Cambia la `List` por una cuadrícula.
            // - Usa `ScrollView { LazyVGrid(columns: columns, spacing: 20) { ... } }`.
            // - Agrega `.padding(.horizontal)` al ScrollView.
            //
            // TODO 4: Arriba de la cuadrícula, agrega un `Picker` segmentado
            // ("Todos" + cada `Category.allCases`) enlazado a `$viewModel.selectedCategory`,
            // y recorre `viewModel.filteredProducts` en lugar de `viewModel.products`.
            List(viewModel.products) { product in
                // TODO 5: Envuelve la tarjeta en `NavigationLink(value: product) { ... }`
                // y agrega `.buttonStyle(.plain)` para quitarle el color azul.
                ProductCard(product: product)
            }
            .navigationTitle("MiniShop")
            // TODO 5: Agrega `.navigationDestination(for: Product.self) { product in ... }`
            // que abra `ProductDetailView(product: product, viewModel: viewModel)`.
        }
    }
}

#Preview {
    ProductGridView()
}
