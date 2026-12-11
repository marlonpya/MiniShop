import Observation

// Estados de la pantalla mientras se pide la información a la API.
enum LoadState: Equatable {
    case loading
    case loaded
    case failed(String)     // guarda el mensaje de error para mostrarlo
}

// ViewModel de la tienda (MVVM, clase 5).
// @MainActor: sus propiedades se cambian en el hilo principal (el de la interfaz).
// @Observable: cuando cambia una propiedad, SwiftUI redibuja las vistas que la usan.
@MainActor
@Observable
final class ProductGridViewModel {
    // Fuente de datos. private(set): solo el ViewModel puede modificarla.
    private(set) var products: [Product] = []
    private(set) var state: LoadState = .loading

    // Categoría elegida en el Picker. nil significa "Todos".
    var selectedCategory: Category?

    // Si es true, se pide una URL que responde con error 500 (para practicar).
    var simulateError = false

    private let service = ProductAPIService()

    // Propiedad calculada: los productos que se ven según el filtro.
    var filteredProducts: [Product] {
        guard let category = selectedCategory else { return products }
        return products.filter { $0.category == category }
    }

    // Pide los productos a la API y actualiza el estado.
    func loadProducts() async {
        state = .loading
        do {
            products = try await service.fetchProducts(simulateError: simulateError)
            state = .loaded
        } catch {
            // TODO 4: muestra el error en la pantalla.
            // Cambia el estado a .failed con el mensaje del error:
            //   state = .failed(error.localizedDescription)
            // (localizedDescription usa el texto de APIError.errorDescription)
        }
    }

    // Marca o desmarca un favorito.
    // Se busca por id (no por posición), porque la lista visible puede estar filtrada.
    func toggleFavorite(_ product: Product) {
        guard let index = products.firstIndex(where: { $0.id == product.id }) else { return }
        products[index].isFavorite.toggle()
    }

    // Estado ACTUAL del favorito (el detalle recibe una copia del producto).
    func isFavorite(_ product: Product) -> Bool {
        products.first { $0.id == product.id }?.isFavorite ?? false
    }
}
