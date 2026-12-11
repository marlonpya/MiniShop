import Foundation

// Errores propios de la API, con un mensaje en español para el usuario.
// LocalizedError: error.localizedDescription devuelve errorDescription.
enum APIError: LocalizedError {
    case invalidURL
    case offline
    case badStatus(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL: "La dirección del servicio no es válida."
        case .offline: "No hay conexión a internet. Revisa tu red e inténtalo de nuevo."
        case .badStatus(let code): "El servidor respondió con el código \(code)."
        case .decoding: "La respuesta del servidor no tiene el formato esperado."
        }
    }
}

// Servicio que habla con la API REST (DummyJSON, gratis y sin clave).
struct ProductAPIService {
    // limit=30: los 30 primeros productos.
    // select=...: pide solo los campos que usa la app (el JSON pesa menos).
    private let productsURL = "https://dummyjson.com/products?limit=30&select=title,description,category,price,thumbnail"

    // DummyJSON responde con el código HTTP que se le pida: sirve para probar errores.
    private let errorURL = "https://dummyjson.com/http/500"

    func fetchProducts(simulateError: Bool = false) async throws -> [Product] {
        // TODO 2: pide los productos a la API (reemplaza las 2 líneas de abajo).
        //   a) Arma la URL:   guard let url = URL(string: ...) else { throw APIError.invalidURL }
        //      Si simulateError es true, usa errorURL; si no, productsURL.
        //   b) Haz el GET:    try await URLSession.shared.data(from: url)
        //      Si falla, lanza APIError.offline.
        //   c) Decodifica:    try JSONDecoder().decode(ProductsResponse.self, from: data)
        //      y convierte:   decoded.products.compactMap { $0.toProduct() }
        //      Si falla, lanza APIError.decoding.
        //
        // TODO 3: entre b) y c), revisa el código HTTP de la respuesta:
        //   guard let http = response as? HTTPURLResponse,
        //         (200...299).contains(http.statusCode) else { throw APIError.badStatus(...) }

        // Por ahora: espera 1 segundo y devuelve los datos de ejemplo (sin internet)
        try await Task.sleep(for: .seconds(1))
        return SampleProducts.all
    }
}
