import Observation

// ViewModel de la tienda (MVVM, clase 5).
// La vista solo dibuja; aquí están los datos y la lógica.
// @Observable: cuando cambia una propiedad, SwiftUI redibuja las vistas que la usan.
@Observable
final class ProductGridViewModel {
    // Fuente de datos. private(set): solo el ViewModel puede modificarla.
    private(set) var products: [Product] = SampleProducts.all

    // Categoría elegida en el Picker. nil significa "Todos".
    var selectedCategory: Category?

    // Propiedad calculada: los productos que se ven según el filtro.
    var filteredProducts: [Product] {
        guard let category = selectedCategory else { return products }
        return products.filter { $0.category == category }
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
