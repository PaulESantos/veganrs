# Arquitectura actualizada de veganrs (Tidy + Rust)

Este documento describe el diseño actualizado del paquete **`veganrs`**
(derivado de `vegan`, bajo licencia GPL-2), concebido para coexistir sin
conflictos con el `vegan` clásico de CRAN mientras adopta: 1.
**Principios Tidy (`tidyverse`)** de forma compatible hacia atrás. 2.
**Aceleración en Rust** reemplazando gradualmente los kernels en C
mediante una librería estática con C-ABI estable (`src/rust`).

------------------------------------------------------------------------

## 1. Arquitectura de backend nativo (Rust + C-ABI + Fortran)

Todos los kernels numéricos en C han sido migrados a Rust
(`src/rust/src/`), manteniendo `src/*.c` únicamente como *bridges* C-ABI
delgados hacia `libvegan_rs.a`:

``` text
R (429 archivos, API clásica + capa tidy)
   │
   ├── .C / .Call (src/init.c — sin cambios de símbolos)
   │      ├── src/vegdist.c    ──► src/rust/src/vegdist.rs    (24 índices + minterms + chaoterms)
   │      ├── src/goffactor.c  ──► src/rust/src/goffactor.rs  (goffactor + wcentre)
   │      ├── src/pnpoly.c     ──► src/rust/src/pnpoly.rs     (ray-casting pnpoly)
   │      ├── src/data2hill.c  ──► src/rust/src/data2hill.rs  (conversión CEP/DECORANA)
   │      ├── src/stepacross.c ──► src/rust/src/stepacross.rs (stepacross, stepabyss, dijkstra, prim)
   │      ├── src/getF.c       ──► src/rust/src/get_f.rs      (pseudo-F, QR, SVD, eigen vía BLAS/LAPACK)
   │      └── src/nestedness.c ──► src/rust/src/nestedness.rs (modelos nulos y rrarefy con RNG de R)
   │
   └── Fortran
          └── (ninguno: decorana.f y monoMDS.f migrados a decorana.rs y monomds.rs)
```

### Decisiones clave de Rust

- **Cero dependencias externas** en `src/rust/Cargo.toml`: compila 100%
  offline con `cargo build --release --lib --offline`.
- **C-ABI estático (`libvegan_rs.a`)**: evita acoplar la compilación a
  `extendr`/`rextendr` o a bindings frágiles de `Rinternals.h`.
- **Optimizaciones aplicadas en esta fase**:
  - Despacho directo `match` en `vegdist.rs` en lugar de punteros a
    función en C, habilitando inlining y auto-vectorización con LLVM
    (`opt-level = 3`, `lto = "thin"`).
  - Pre-cálculo de `sqrt(w[i])` fuera del bucle de columnas en
    `goffactor.rs::rs_wcentre`.
  - DFS iterativo en `stepacross.rs::visitabyss_iter` para evitar
    desbordamiento de pila en grafos grandes.

------------------------------------------------------------------------

## 2. Capa Tidy compatible hacia atrás (`R/tidy-vegan.R`)

Se preservan todas las funciones clásicas de `vegan` sin cambios
destructivos y se añaden:

### Métodos S3 de `generics` (`broom`-style)

- [`tidy()`](https://generics.r-lib.org/reference/tidy.html): `cca`
  (cubre `rda`, `capscale`, `dbrda`, `pca`, `pco`), `metaMDS`,
  `monoMDS`, `decorana`, `anosim`, `mantel`, `envfit`, `specpool`.
- [`glance()`](https://generics.r-lib.org/reference/glance.html): `cca`,
  `metaMDS`, `monoMDS`, `decorana`, `anosim`, `mantel`.
- [`augment()`](https://generics.r-lib.org/reference/augment.html):
  `cca`, `metaMDS`.

### Helpers pipe-friendly (`|>`) con prefijo `vrs_*` (sin colisiones con `vegan`)

- [`vrs_backend()`](https://paulesantos.github.io/veganrs/reference/vrs_backend.md)
  — informa paquete, versión y backend nativo activo (`rust`).
- `vrs_dist(.data, method = "bray", as_tibble = FALSE, ...)`
- `vrs_tidy_dist(x, diag = FALSE, upper = FALSE)`
- `vrs_diversity(.data, index = "shannon", ...)`
- `vrs_specnumber(.data, ...)`
- `vrs_scores(x, display = "sites", choices = 1:2, ...)`
- `vrs_eigenvals(x, ...)`

------------------------------------------------------------------------

## 3. Hoja de ruta (Fase 2)

1.  Portar `src/getF.c` (508 líneas) a `src/rust/src/get_f.rs`.
2.  Portar `src/nestedness.c` (1,462 líneas) a
    `src/rust/src/nestedness.rs` (usando RNG compatible con
    `unif_rand()` de R).
3.  Evaluar paralelización opcional con `rayon` para `vegdist` en
    matrices muy grandes (`nr > 1000`).
4.  Evaluar migración futura de `decorana.f` y `monoMDS.f`.
5.  Añadir métodos
    [`tidy()`](https://generics.r-lib.org/reference/tidy.html)/[`glance()`](https://generics.r-lib.org/reference/glance.html)/[`augment()`](https://generics.r-lib.org/reference/augment.html)
    para `betadisper`, `procrustes`, `radfit` y `specaccum`.
