import Foundation

// DTO (Data Transfer Object): la forma EXACTA del JSON que envía la API.
// GET https://dummyjson.com/products devuelve:
// {
//   "products": [ { "id": 1, "title": "...", "price": 9.99, ... } ],
//   "total": 194, "skip": 0, "limit": 30
// }

// La respuesta completa. Solo se declaran las claves que se usan:
// las demás ("total", "skip", "limit") se ignoran al decodificar.
struct ProductsResponse: Decodable {
    let products: [ProductDTO]
}

// Un producto tal como viene en el JSON.
struct ProductDTO: Decodable {
    let id: Int
    let name: String
    let details: String
    let category: String
    let price: Double
    let imageURL: String

    // TODO 1: agrega el enum CodingKeys.
    // Sin él, Swift busca en el JSON las claves "name", "details" e "imageURL",
    // que NO existen (se llaman "title", "description" y "thumbnail") y la decodificación falla.
    //
    // enum CodingKeys: String, CodingKey {
    //     case id, category, price
    //     case name = "title"
    //     ...
    // }

    // Convierte el DTO en el modelo de la app.
    // Devuelve nil si la categoría no es una de las nuestras.
    func toProduct() -> Product? {
        guard let category = Category(rawValue: category) else { return nil }
        return Product(id: id,
                       name: name,
                       category: category,
                       price: price,
                       imageURL: URL(string: imageURL),
                       details: details)
    }
}
