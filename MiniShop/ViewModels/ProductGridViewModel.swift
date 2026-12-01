import Observation

// ViewModel de la tienda (MVVM, clase 5).
// La vista solo dibuja; aquí están los datos y la lógica.
// @Observable: cuando cambia una propiedad, SwiftUI redibuja las vistas que la usan.
@Observable
final class ProductGridViewModel {
    // Fuente de datos. private(set): solo el ViewModel puede modificarla.
    private(set) var products: [Product] = SampleProducts.all

    // TODO 4: Filtro por categoría
    // - Agrega `var selectedCategory: Category?` (nil significa "Todos").
    // - Agrega la propiedad calculada `var filteredProducts: [Product]`:
    //   si no hay categoría elegida devuelve todos; si hay, filtra por `category`.

    // TODO 6: Favoritos
    // - `func toggleFavorite(_ product: Product)`: busca el índice por `id`
    //   (no por posición) y cambia `isFavorite` con `.toggle()`.
    // - `func isFavorite(_ product: Product) -> Bool`: devuelve el valor ACTUAL
    //   buscando el producto por `id` en `products`.
}
