# MiniShop: cuadrículas con SwiftUI

[![Compilar](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml/badge.svg?branch=clase8)](https://github.com/marlonpya/MiniShop/actions/workflows/compilar.yml?query=branch%3Aclase8)

Proyecto de la **Clase 8** del curso *Desarrollo de Aplicaciones Móviles II* (CIBERTEC): **Tema 8, colecciones en cuadrícula** con SwiftUI (`LazyVGrid`).

| Rama | Para qué |
|---|---|
| [`clase8-init`](https://github.com/marlonpya/MiniShop/tree/clase8-init) (por defecto) | **Punto de partida** de la clase: una `List` simple y 7 `TODO` para convertirla en cuadrícula |
| **`clase8`** (esta) | **Proyecto terminado**: la solución para comparar |

> En clase descarga **`clase8-init`**. Usa esta rama (`clase8`) al final para comparar tu código.

Una tienda pequeña: los productos se muestran en una **cuadrícula que se adapta al tamaño de la pantalla**, se filtran por categoría y se marcan como favoritos desde el detalle.

> **Funciona sin internet.** Los productos son datos de ejemplo y las imágenes son íconos de SF Symbols. El código está en **inglés** (como en un equipo real) y los comentarios en **español**.

## Cómo abrirlo

1. Descarga **esta rama**: elige **`clase8`** en el selector de ramas y luego **Code → Download ZIP**, o `git clone -b clase8 https://github.com/marlonpya/MiniShop.git`.
2. Abre `MiniShop.xcodeproj` con **Xcode 16 o posterior**.
3. Elige un simulador con **iOS 17 o superior** y presiona **⌘R**.
4. Gira el simulador (**⌘ →**): la cuadrícula pasa de 2 a más columnas sola.

## Del inicio a la solución

Qué resolvió cada `TODO` de la rama `clase8-init`:

| TODO | Archivo | Solución |
|---|---|---|
| 1 | `ProductGridView` | `columns = [GridItem(.adaptive(minimum: 160), spacing: 16)]` |
| 2 | `ProductGridView` | `List` → `ScrollView` + `LazyVGrid(columns:spacing:)` |
| 3 | `ProductCard` | Fondo de color con el ícono, nombre con `lineLimit(2, reservesSpace: true)` y precio |
| 4 | ViewModel + `ProductGridView` | `selectedCategory`, `filteredProducts` y `Picker` segmentado |
| 5 | `ProductGridView` | `NavigationLink(value:)`, `.buttonStyle(.plain)` y `navigationDestination(for:)` |
| 6 | ViewModel + `ProductDetailView` | `toggleFavorite(_:)`, `isFavorite(_:)` y el botón Agregar / Quitar |
| 7 | `ProductCard` | Corazón en la esquina con `.overlay(alignment: .topTrailing)` |

## Arquitectura (MVVM)

```
ProductGridView ──► ProductGridViewModel ──► SampleProducts
ProductDetailView ─┘   (@Observable)          (datos de ejemplo)
```

- Las **vistas** solo dibujan.
- El **ViewModel** guarda los productos, el filtro y los favoritos.
- La cuadrícula y el detalle **comparten el mismo ViewModel**: un favorito marcado en el detalle aparece en la tarjeta al volver.

## Estructura

```
MiniShop/
├─ MiniShopApp.swift
├─ Models/
│  └─ Product.swift               struct Product + enum Category
├─ Data/
│  └─ SampleProducts.swift        12 productos de ejemplo
├─ ViewModels/
│  └─ ProductGridViewModel.swift  filtro, favoritos (@Observable)
└─ Views/
   ├─ ProductGridView.swift       ScrollView + LazyVGrid + Picker
   ├─ ProductCard.swift           la "celda" reutilizable
   └─ ProductDetailView.swift     detalle + botón de favorito
```

## Qué aprende cada archivo

| Archivo | Concepto | Qué mirar |
|---|---|---|
| `Views/ProductGridView.swift` | `LazyVGrid` y `GridItem` | Las tres formas de columnas (A, B y C) comentadas para probar |
| `Views/ProductCard.swift` | Celda reutilizable | `lineLimit(2, reservesSpace: true)` para que todas las tarjetas midan igual |
| `ViewModels/ProductGridViewModel.swift` | MVVM | `filteredProducts` (propiedad calculada) y `toggleFavorite` (busca por id) |
| `Views/ProductDetailView.swift` | Estado compartido | Recibe el ViewModel y pregunta `isFavorite(_:)` para ver el valor actual |
| `Models/Product.swift` | Modelo | `struct` con `Identifiable` y `Hashable`; precio en soles con `.currency(code: "PEN")` |

## Resumen: tipos de columna

| `GridItem` | Qué hace | Cuándo usarlo |
|---|---|---|
| `.adaptive(minimum: 160)` | Tantas columnas de al menos 160 pt como quepan | Catálogos que deben verse bien en iPhone y iPad |
| `.flexible()` | Un número fijo de columnas que se reparten el ancho | Siempre 2 o 3 columnas |
| `.fixed(110)` | Columna de ancho exacto | Íconos o elementos de tamaño fijo |

**¿Por qué "Lazy"?** `LazyVGrid` crea cada tarjeta solo cuando está por aparecer en pantalla. Con 12 productos no se nota; con 1 000, sí.

**¿Lista o cuadrícula?** `List` para texto que se lee de arriba abajo (contactos, ajustes). Cuadrícula cuando lo importante es la imagen (fotos, productos, películas).

## Pruébalo

1. Cambia de categoría con el selector de arriba.
2. Entra a un producto y toca **Agregar a favoritos**. Vuelve: la tarjeta muestra un corazón.
3. Gira el simulador y mira cuántas columnas aparecen.
4. En `ProductGridView.swift`, comenta la opción **A** y descomenta la **B**. Vuelve a girar el simulador.

## Retos

1. **Básico:** cambia a **3 columnas fijas** con `GridItem(.fixed(...))`.
2. **Intermedio:** muestra cuántos favoritos hay en la barra de navegación (por ejemplo, `"MiniShop (3 ♥)"`). Pista: una propiedad calculada `favoritesCount` en el ViewModel.
3. **Avanzado:** agrega arriba de la cuadrícula una fila horizontal de **Favoritos** con `ScrollView(.horizontal)` y `LazyHGrid`.

**Evidencia:** captura o video corto del reto funcionando.

## Lo que viene

En el **Tema 9** los productos dejarán de venir de `SampleProducts` y llegarán de una **API REST**. Gracias a MVVM, solo cambia de dónde salen los datos; las vistas siguen iguales.
