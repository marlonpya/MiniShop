import SwiftUI

struct ProductGridView: View {
    // La vista principal crea el ViewModel (una sola vez) y es su dueña.
    @State private var viewModel = ProductGridViewModel()

    // Columnas adaptables: entran tantas columnas de al menos 160 pt como quepan.
    private let columns = [GridItem(.adaptive(minimum: 160), spacing: 16)]

    var body: some View {
        NavigationStack {
            // Según el estado se muestra una pantalla distinta
            Group {
                switch viewModel.state {
                case .loading:
                    ProgressView("Cargando productos…")
                case .failed(let message):
                    ContentUnavailableView {
                        Label("No se pudo cargar", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Reintentar") {
                            Task { await viewModel.loadProducts() }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                case .loaded:
                    productGrid
                }
            }
            .navigationTitle("MiniShop")
            .navigationDestination(for: Product.self) { product in
                // El detalle recibe el MISMO ViewModel: así comparten los favoritos.
                ProductDetailView(product: product, viewModel: viewModel)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Toggle("Simular error", isOn: $viewModel.simulateError)
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
        }
        // .task: se ejecuta al aparecer la vista y se cancela si desaparece.
        .task { await viewModel.loadProducts() }
        // Al cambiar el interruptor se vuelve a pedir la información.
        .onChange(of: viewModel.simulateError) {
            Task { await viewModel.loadProducts() }
        }
    }

    // La cuadrícula de la clase 8
    private var productGrid: some View {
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
        // Deslizar hacia abajo para volver a cargar
        .refreshable { await viewModel.loadProducts() }
    }
}

#Preview {
    ProductGridView()
}
