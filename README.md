# MiniShop · punto de partida (Clase 9)

[![Compilar](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml/badge.svg?branch=clase9-init)](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml?query=branch%3Aclase9-init)

Proyecto de la **Clase 9** del curso *Desarrollo de Aplicaciones Móviles II* (CIBERTEC): **Tema 9, implementación de un API y servicios REST**, con SwiftUI.

| Rama | Para qué |
|---|---|
| **`clase9-init`** (esta, por defecto) | **Punto de partida**: la tienda con datos de ejemplo y 5 `TODO` para traerlos de una API |
| [`clase9`](https://github.com/marlonpya/MiniShop/tree/clase9) | **Proyecto terminado**: la solución para comparar al final |

Vamos a cambiar los productos de ejemplo por los de una **API real**: [DummyJSON](https://dummyjson.com), gratis y sin clave.

> El código está en **inglés** y los comentarios en **español**.

## Cómo empezar

1. Descarga **esta rama** (es la rama por defecto del repositorio):
   - En GitHub: **Code → Download ZIP** (ya estás en `clase9-init`).
   - O con git: `git clone https://github.com/marlonpya/MiniShop.git`
2. Abre `MiniShop.xcodeproj` con **Xcode 16 o posterior**.
3. Elige un simulador con **iOS 17 o superior** y presiona **⌘R**.
4. Verás 8 productos de ejemplo, sin imágenes. Al terminar los TODO serán **30 productos de la API con sus fotos**.
5. Abre en el navegador la URL de la API y mira el JSON:
   `https://dummyjson.com/products?limit=30&select=title,description,category,price,thumbnail`

**Para ver los TODO en Xcode:** busca `TODO` con **⌘⇧F**.

## Qué ya está hecho

| Archivo | Estado |
|---|---|
| `Models/Product.swift` | ✅ `Product` con `imageURL` y las 4 categorías de la API |
| `Models/ProductDTO.swift` | 🟡 El DTO existe, pero le faltan las `CodingKeys` |
| `Services/ProductAPIService.swift` | 🟡 `APIError` listo; `fetchProducts` devuelve datos de ejemplo |
| `ViewModels/ProductGridViewModel.swift` | 🟡 `LoadState` y la carga; falta mostrar el error |
| `Views/ProductGridView.swift` | ✅ Pantalla de carga, error con Reintentar y cuadrícula |
| `Views/ProductImage.swift` | 🟡 Un ícono gris: hay que cambiarlo por `AsyncImage` |

## Los 5 TODO (en orden)

| TODO | Archivo | Qué haces | Concepto |
|---|---|---|---|
| **1** | `ProductDTO` | Agrega `enum CodingKeys` (`title`, `description`, `thumbnail`) | `Codable` |
| **2** | `ProductAPIService` | URL → `URLSession.shared.data(from:)` → `JSONDecoder` | Petición GET |
| **3** | `ProductAPIService` | Revisa que el código HTTP esté entre 200 y 299 | Códigos HTTP |
| **4** | `ProductGridViewModel` | En el `catch`, cambia el estado a `.failed(...)` | Manejo de errores |
| **5** | `ProductImage` | Cambia el ícono por `AsyncImage(url:)` | Imágenes remotas |

### Pistas

- **TODO 1:** sin `CodingKeys`, la app compila pero falla al decodificar: Swift busca la clave `"name"` y en el JSON se llama `"title"`. Haz el TODO 2 antes que el 1 y mira el mensaje de error.
- **TODO 2:** `data(from:)` devuelve una tupla `(Data, URLResponse)`. Lleva `try await`.
- **TODO 3:** `response` es un `URLResponse`; conviértelo con `as? HTTPURLResponse` para leer `statusCode`.
- **TODO 4:** prueba el error con el menú **⋯ → Simular error** (pide `dummyjson.com/http/500`).
- **TODO 5:** `AsyncImage` descarga sola; con `phase` decides qué mostrar mientras carga o si falla.

### ¿Terminaste?

Compara con la rama [`clase9`](https://github.com/marlonpya/MiniShop/tree/clase9). Reto: cambia la URL por `https://dummyjson.com/products/category/smartphones` y agrega la categoría `smartphones` al enum.
