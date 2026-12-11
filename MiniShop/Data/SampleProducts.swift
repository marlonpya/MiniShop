// Datos de ejemplo: los usan las vistas previas (#Preview), sin internet.
// Desde la clase 9 la app los pide a la API con ProductAPIService.
enum SampleProducts {
    static let all: [Product] = [
        Product(id: 1, name: "Máscara de pestañas", category: .beauty, price: 9.99,
                imageURL: nil, details: "Volumen y largo, resistente al agua."),
        Product(id: 2, name: "Paleta de sombras", category: .beauty, price: 19.99,
                imageURL: nil, details: "Doce tonos mate y brillantes."),
        Product(id: 6, name: "Perfume floral", category: .fragrances, price: 79.99,
                imageURL: nil, details: "Notas de jazmín y vainilla."),
        Product(id: 7, name: "Colonia cítrica", category: .fragrances, price: 49.99,
                imageURL: nil, details: "Fresca, para el día."),
        Product(id: 11, name: "Cama de dos plazas", category: .furniture, price: 1899.99,
                imageURL: nil, details: "Cabecera tapizada."),
        Product(id: 12, name: "Sillón de lectura", category: .furniture, price: 499.99,
                imageURL: nil, details: "Tela suave y apoyabrazos."),
        Product(id: 16, name: "Manzanas", category: .groceries, price: 1.99,
                imageURL: nil, details: "Un kilo de manzanas rojas."),
        Product(id: 17, name: "Café en grano", category: .groceries, price: 8.99,
                imageURL: nil, details: "Tostado medio, 500 g.")
    ]
}
