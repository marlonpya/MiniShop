// Datos de ejemplo: funcionan sin internet.
// En el Tema 9 estos productos vendrán de una API.
enum SampleProducts {
    static let all: [Product] = [
        Product(id: 1, name: "Audífonos inalámbricos", category: .technology, price: 129.90,
                symbol: "headphones", details: "Bluetooth, 30 horas de batería y cancelación de ruido."),
        Product(id: 2, name: "Smartwatch", category: .technology, price: 349.00,
                symbol: "applewatch", details: "Mide pasos, ritmo cardiaco y notificaciones del celular."),
        Product(id: 3, name: "Teclado mecánico", category: .technology, price: 219.50,
                symbol: "keyboard", details: "Switches silenciosos y luz de fondo."),
        Product(id: 4, name: "Parlante portátil", category: .technology, price: 159.90,
                symbol: "hifispeaker", details: "Resistente al agua, ideal para la playa."),
        Product(id: 5, name: "Lámpara de escritorio", category: .home, price: 89.90,
                symbol: "lamp.desk", details: "Luz LED con tres niveles de brillo."),
        Product(id: 6, name: "Cafetera", category: .home, price: 199.00,
                symbol: "cup.and.saucer", details: "Prepara hasta 12 tazas de café pasado."),
        Product(id: 7, name: "Sillón", category: .home, price: 899.00,
                symbol: "sofa", details: "Tapiz lavable, para dos personas."),
        Product(id: 8, name: "Plantas de interior", category: .home, price: 45.00,
                symbol: "leaf", details: "Set de tres macetas pequeñas."),
        Product(id: 9, name: "Pelota de fútbol", category: .sports, price: 79.90,
                symbol: "soccerball", details: "Talla 5, cosida a mano."),
        Product(id: 10, name: "Bicicleta", category: .sports, price: 1299.00,
                 symbol: "bicycle", details: "Aro 29, 21 velocidades."),
        Product(id: 11, name: "Mancuernas", category: .sports, price: 149.00,
                 symbol: "dumbbell", details: "Par de 5 kg con agarre antideslizante."),
        Product(id: 12, name: "Zapatillas para correr", category: .sports, price: 289.90,
                 symbol: "shoe", details: "Livianas, con buena amortiguación.")
    ]
}
