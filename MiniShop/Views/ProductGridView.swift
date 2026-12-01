import SwiftUI

struct ProductGridView: View {
    // La vista principal crea el ViewModel (una sola vez) y es su dueña.
    @State private var viewModel = ProductGridViewModel()

    // Columnas de la cuadrícula. Prueba cada opción:
    // A) Adaptables: entran tantas columnas de al menos 160 pt como quepan
    //    (2 en iPhone vertical, más en horizontal o en iPad).
    private let columns = [GridItem(.adaptive(minimum: 160), spacing: 16)]

    // B) Flexibles: siempre 2 columnas que se reparten el ancho.
    // private let columns = [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]

    // C) Fijas: columnas de ancho exacto (reto básico: 3 columnas fijas).
    // private let columns = [GridItem(.fixed(110)), GridItem(.fixed(110)), GridItem(.fixed(110))]

    var body: some View {
        NavigationStack {
            // ScrollView + LazyVGrid: "Lazy" crea las tarjetas solo cuando van a aparecer en pantalla.
            ScrollView {
                Picker("Categoría", selection: $viewModel.selectedCategory) {
                    Text("Todos").tag(Category?.none)
                    ForEach(Category.allCases) { category in
                        Text(category.title).tag(Optional(category))
                    }
                }
                .pickerStyle(.segmented)
                .padding(.bottom, 8)

                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.filteredProducts) { product in
                        NavigationLink(value: product) {
                            ProductCard(product: product)
                        }
                        .buttonStyle(.plain)   // sin el color azul de los enlaces
                    }
                }
            }
            .padding(.horizontal)
            .navigationTitle("MiniShop")
            .navigationDestination(for: Product.self) { product in
                // El detalle recibe el MISMO ViewModel: así comparten los favoritos.
                ProductDetailView(product: product, viewModel: viewModel)
            }
        }
    }
}

#Preview {
    ProductGridView()
}
