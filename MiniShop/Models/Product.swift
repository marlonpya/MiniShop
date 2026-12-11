import SwiftUI

// Categorías de la tienda.
// Desde la clase 9 coinciden con las categorías de la API (DummyJSON):
// el rawValue es el texto que llega en el JSON ("beauty", "fragrances"...).
enum Category: String, CaseIterable, Identifiable {
    case beauty
    case fragrances
    case furniture
    case groceries

    var id: Self { self }

    // Texto que ve el usuario
    var title: String {
        switch self {
        case .beauty: "Belleza"
        case .fragrances: "Perfumes"
        case .furniture: "Muebles"
        case .groceries: "Abarrotes"
        }
    }

    // Color de la categoría (fondo mientras carga la imagen)
    var color: Color {
        switch self {
        case .beauty: .pink
        case .fragrances: .purple
        case .furniture: .brown
        case .groceries: .green
        }
    }
}

// Modelo de un producto, el que usan las vistas.
// No es Decodable: el JSON se lee con ProductDTO y luego se convierte a Product.
// Identifiable: para ForEach. Hashable: para navegar con NavigationLink(value:).
struct Product: Identifiable, Hashable {
    let id: Int
    let name: String
    let category: Category
    let price: Double
    let imageURL: URL?          // imagen remota (clase 9); nil en los datos de ejemplo
    let details: String
    var isFavorite: Bool = false
}

extension Product {
    // La API da los precios en dólares: "US$ 9.99"
    var formattedPrice: String {
        price.formatted(.currency(code: "USD").locale(Locale(identifier: "es_PE")))
    }
}
