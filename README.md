# MiniShop: consumo de API REST con SwiftUI

[![Compilar](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml/badge.svg?branch=clase9)](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml?query=branch%3Aclase9)

Proyecto de la **Clase 9** del curso *Desarrollo de Aplicaciones Móviles II* (CIBERTEC): **Tema 9, implementación de un API y servicios REST**, con SwiftUI (`URLSession`, `Codable` y `AsyncImage`).

| Rama | Para qué |
|---|---|
| [`clase9-init`](https://github.com/marlonpya/MiniShop/tree/clase9-init) (por defecto) | **Punto de partida** de la clase: la tienda de la clase 8 con datos de ejemplo y 5 `TODO` |
| **`clase9`** (esta) | **Proyecto terminado**: la solución para comparar |
| [`clase8`](https://github.com/marlonpya/MiniShop/tree/clase8) | La clase anterior (cuadrícula con datos locales) |

> En clase descarga **`clase9-init`**. Usa esta rama (`clase9`) al final para comparar tu código.

La tienda de la clase 8 ahora pide sus productos a una **API real**: [DummyJSON](https://dummyjson.com), gratis y sin clave. Muestra un indicador mientras carga, un mensaje con **Reintentar** si algo falla y las **imágenes remotas** de cada producto.

> **Necesita internet.** Si no hay conexión, la app muestra el error y el botón Reintentar. El código está en **inglés** y los comentarios en **español**.

## Cómo abrirlo

1. Descarga **esta rama**: elige **`clase9`** en el selector de ramas y luego **Code → Download ZIP**, o `git clone -b clase9 https://github.com/marlonpya/MiniShop.git`.
2. Abre `MiniShop.xcodeproj` con **Xcode 16 o posterior**.
3. Elige un simulador con **iOS 17 o superior** y presiona **⌘R**.
4. Prueba el error: menú **⋯** (arriba a la derecha) → **Simular error**. La app pide `dummyjson.com/http/500` y muestra *"El servidor respondió con el código 500"*.

## La API

```
GET https://dummyjson.com/products?limit=30&select=title,description,category,price,thumbnail
```

Ábrela en el navegador para ver el JSON:

```json
{
  "products": [
    { "id": 1, "title": "Essence Mascara Lash Princess", "description": "...",
      "category": "beauty", "price": 9.99, "thumbnail": "https://cdn.dummyjson.com/..." }
  ],
  "total": 194, "skip": 0, "limit": 30
}
```

| Parámetro | Qué hace |
|---|---|
| `limit=30` | Solo los 30 primeros productos (4 categorías: `beauty`, `fragrances`, `furniture`, `groceries`) |
| `select=...` | Solo los campos que usa la app: el JSON pesa menos |
| `/http/500` | DummyJSON responde con el código que pidas (404, 500…): sirve para probar errores |

## Del inicio a la solución

Qué resolvió cada `TODO` de la rama `clase9-init`:

| TODO | Archivo | Solución |
|---|---|---|
| 1 | `Models/ProductDTO.swift` | `enum CodingKeys`: `name = "title"`, `details = "description"`, `imageURL = "thumbnail"` |
| 2 | `Services/ProductAPIService.swift` | `URL(string:)`, `URLSession.shared.data(from:)` y `JSONDecoder().decode(ProductsResponse.self, from:)` |
| 3 | `Services/ProductAPIService.swift` | `guard (200...299).contains(http.statusCode) else { throw APIError.badStatus(...) }` |
| 4 | `ViewModels/ProductGridViewModel.swift` | En el `catch`: `state = .failed(error.localizedDescription)` |
| 5 | `Views/ProductImage.swift` | `AsyncImage(url:)` con `phase`: cargando, imagen y error |

## Arquitectura (MVVM + servicio)

```
ProductGridView ──► ProductGridViewModel ──► ProductAPIService ──► dummyjson.com
ProductDetailView ─┘  (@Observable, LoadState)   (URLSession)
                                                    │
                                      JSON ─► ProductDTO ─► Product
                                             (Decodable)   (modelo de la app)
```

- Las **vistas** solo dibujan según el estado: `loading`, `loaded` o `failed`.
- El **ViewModel** pide los datos, guarda el estado y los favoritos.
- El **servicio** hace la petición HTTP, revisa el código de respuesta y decodifica el JSON.
- El **DTO** tiene la forma del JSON; `toProduct()` lo convierte en el `Product` que usan las vistas.

## Estructura

```
MiniShop/
├─ MiniShopApp.swift
├─ Models/
│  ├─ Product.swift               struct Product + enum Category (categorías de la API)
│  └─ ProductDTO.swift            ProductsResponse + ProductDTO (Decodable, CodingKeys)
├─ Services/
│  └─ ProductAPIService.swift     URLSession + APIError
├─ Data/
│  └─ SampleProducts.swift        datos para las vistas previas (#Preview)
├─ ViewModels/
│  └─ ProductGridViewModel.swift  LoadState, carga, filtro y favoritos
└─ Views/
   ├─ ProductGridView.swift       estados + cuadrícula + menú "Simular error"
   ├─ ProductCard.swift           la celda de la cuadrícula
   ├─ ProductImage.swift          AsyncImage reutilizable
   └─ ProductDetailView.swift     detalle + favorito
```

## Qué aprende cada archivo

| Archivo | Concepto | Qué mirar |
|---|---|---|
| `Models/ProductDTO.swift` | `Codable` | `CodingKeys` cuando el nombre en Swift no es igual a la clave del JSON |
| `Services/ProductAPIService.swift` | `URLSession` + `async/await` | Los 4 pasos: URL → GET → código HTTP → decodificar |
| `Services/ProductAPIService.swift` | Errores propios | `APIError: LocalizedError` con mensajes en español |
| `ViewModels/ProductGridViewModel.swift` | Estados de carga | `enum LoadState` y `loadProducts()` con `do / catch` |
| `Views/ProductGridView.swift` | Pantallas por estado | `switch viewModel.state`, `.task`, `.refreshable` y `ContentUnavailableView` |
| `Views/ProductImage.swift` | `AsyncImage` | `phase`: `.empty`, `.success`, `.failure` |

## Códigos HTTP que hay que conocer

| Código | Significa | En la app |
|---|---|---|
| **200** | OK | Se decodifica el JSON |
| **404** | No encontrado (URL mal escrita) | `APIError.badStatus(404)` |
| **500** | Error del servidor | `APIError.badStatus(500)` (prueba con *Simular error*) |
| — | Sin conexión | `APIError.offline` |
