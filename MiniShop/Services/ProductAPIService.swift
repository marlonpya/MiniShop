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
        // 1. Armar la URL
        guard let url = URL(string: simulateError ? errorURL : productsURL) else {
            throw APIError.invalidURL
        }

        // 2. Hacer la petición GET. await: espera sin congelar la pantalla.
        let result: (Data, URLResponse)
        do {
            result = try await URLSession.shared.data(from: url)
        } catch {
            throw APIError.offline
        }
        let (data, response) = result

        // 3. Revisar el código HTTP: 200...299 es éxito; 404, 500... son errores.
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw APIError.badStatus((response as? HTTPURLResponse)?.statusCode ?? 0)
        }

        // 4. Decodificar el JSON con Codable y convertir cada DTO en Product.
        do {
            let decoded = try JSONDecoder().decode(ProductsResponse.self, from: data)
            return decoded.products.compactMap { $0.toProduct() }
        } catch {
            throw APIError.decoding
        }
    }
}
