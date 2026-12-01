# MiniShop · punto de partida (Clase 8)

[![Compilar](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml/badge.svg?branch=clase8-init)](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml?query=branch%3Aclase8-init)

Proyecto de la **Clase 8** del curso *Desarrollo de Aplicaciones Móviles II* (CIBERTEC): **Tema 8, colecciones en cuadrícula** con SwiftUI (`LazyVGrid`).

| Rama | Para qué |
|---|---|
| **`clase8-init`** (esta) | **Punto de partida**: una `List` simple y 7 `TODO` para convertirla en cuadrícula |
| [`clase8`](https://github.com/marlonpya/MiniShop/tree/clase8) / `main` | **Proyecto terminado**: la solución para comparar al final |

> **Funciona sin internet.** Los productos son datos de ejemplo y las imágenes son íconos de SF Symbols. El código está en **inglés** (como en un equipo real) y los comentarios en **español**.

## Cómo empezar

1. Descarga **esta rama**:
   - En GitHub, elige **`clase8-init`** en el selector de ramas y luego **Code → Download ZIP**.
   - O con git: `git clone -b clase8-init https://github.com/marlonpya/MiniShop.git`
2. Abre `MiniShop.xcodeproj` con **Xcode 16 o posterior**.
3. Elige un simulador con **iOS 17 o superior** y presiona **⌘R**.
4. Verás los 12 productos en una **lista simple**. Al terminar los TODO será una cuadrícula con filtro, detalle y favoritos.

**Para ver los TODO en Xcode:** busca `TODO` con **⌘⇧F**, o abre el archivo y mira el menú de símbolos de la barra superior del editor.

## Qué ya está hecho

| Archivo | Estado |
|---|---|
| `Models/Product.swift` | ✅ Completo: `struct Product`, `enum Category`, precio en soles |
| `Data/SampleProducts.swift` | ✅ Completo: 12 productos de ejemplo |
| `ViewModels/ProductGridViewModel.swift` | 🟡 Solo `products`: falta el filtro y los favoritos |
| `Views/ProductGridView.swift` | 🟡 Una `List`: hay que convertirla en cuadrícula |
| `Views/ProductCard.swift` | 🟡 Solo texto: hay que diseñar la tarjeta |
| `Views/ProductDetailView.swift` | 🟡 Muestra el producto: falta el botón de favorito |

## Los 7 TODO (en orden)

Después de cada paso la app **vuelve a compilar**: ejecútala y mira el cambio.

| TODO | Archivo | Qué haces | Concepto |
|---|---|---|---|
| **1** | `ProductGridView` | Define `columns` con `GridItem(.adaptive(minimum: 160))` | `GridItem` |
| **2** | `ProductGridView` | Cambia la `List` por `ScrollView` + `LazyVGrid` | Cuadrícula y *lazy* |
| **3** | `ProductCard` | Diseña la tarjeta: color, ícono, nombre y precio | Celda reutilizable |
| **4** | ViewModel + `ProductGridView` | `selectedCategory`, `filteredProducts` y un `Picker` | Filtro en el ViewModel |
| **5** | `ProductGridView` | `NavigationLink(value:)` y `navigationDestination` | Navegación |
| **6** | ViewModel + `ProductDetailView` | `toggleFavorite`, `isFavorite` y el botón del detalle | ViewModel compartido |
| **7** | `ProductCard` | Corazón en la tarjeta si es favorito | `overlay` |

### Pistas

- **TODO 1–2:** `LazyVGrid` no tiene scroll propio: siempre va dentro de un `ScrollView`. Gira el simulador (**⌘ →**) y mira cuántas columnas aparecen.
- **TODO 3:** `lineLimit(2, reservesSpace: true)` hace que todas las tarjetas midan igual aunque el nombre sea corto.
- **TODO 4:** la selección es opcional (`Category?`), así que cada `tag` también: `Text("Todos").tag(Category?.none)` y `.tag(Optional(category))`.
- **TODO 5:** si la tarjeta se ve azul, te falta `.buttonStyle(.plain)` en el `NavigationLink`.
- **TODO 6:** busca por `id` con `firstIndex(where:)`, no por posición: la lista visible puede estar filtrada.
- **TODO 6:** el detalle recibe una **copia** del producto (`struct`). Para saber si es favorito, pregúntale al ViewModel.

### ¿Terminaste?

1. Marca un favorito en el detalle y vuelve: la tarjeta debe mostrar el corazón.
2. Compara tu código con la rama [`clase8`](https://github.com/marlonpya/MiniShop/tree/clase8).
3. Sigue con los **retos** del README de la rama `clase8`: 3 columnas fijas, contador de favoritos y fila horizontal con `LazyHGrid`.

## Errores comunes

| Síntoma | Causa | Solución |
|---|---|---|
| La cuadrícula no hace scroll | Falta el `ScrollView` | Envuelve el `LazyVGrid` en `ScrollView` |
| Las tarjetas se ven azules | Estilo del `NavigationLink` | `.buttonStyle(.plain)` |
| Tarjetas de distinta altura | Nombres de 1 y 2 líneas | `lineLimit(2, reservesSpace: true)` |
| El Picker no marca la opción | El `tag` no es opcional | `.tag(Optional(category))` |
| El botón del detalle no cambia de texto | Se lee la copia `product.isFavorite` | Pregunta al ViewModel: `isFavorite(_:)` |
