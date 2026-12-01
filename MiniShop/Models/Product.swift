import SwiftUI

// Categorías de la tienda.
// CaseIterable permite recorrerlas todas con Category.allCases (para el Picker).
enum Category: String, CaseIterable, Identifiable {
    case technology
    case home
    case sports

    var id: Self { self }

    // Texto que ve el usuario
    var title: String {
        switch self {
        case .technology: "Tecnología"
        case .home: "Hogar"
        case .sports: "Deportes"
        }
    }

    // Color de fondo de las tarjetas de esta categoría
    var color: Color {
        switch self {
        case .technology: .blue
        case .home: .orange
        case .sports: .green
        }
    }
}

// Modelo de un producto.
// Es un struct: solo guarda datos. La lógica vive en el ViewModel.
// Identifiable: para ForEach. Hashable: para navegar con NavigationLink(value:).
struct Product: Identifiable, Hashable {
    let id: Int
    let name: String
    let category: Category
    let price: Double
    let symbol: String          // nombre de un ícono de SF Symbols
    let details: String
    var isFavorite: Bool = false
}

extension Product {
    // Precio en soles con el formato de Perú: "S/ 129.90"
    var formattedPrice: String {
        price.formatted(.currency(code: "PEN").locale(Locale(identifier: "es_PE")))
    }
}
