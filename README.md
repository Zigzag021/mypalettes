
# mypalettes

`mypalettes` is a personal R package containing custom color palettes
for data visualization.

The primary palette is **Purple Morning 8**, originally created by
Sarahboev on [Lospec](https://lospec.com/palette-list/purplemorning8).

## Installation

You can install the development version of mypalettes from
[GitHub](https://github.com/) with:

``` r
# install.packages("remotes")
remotes::install_github("Zigzag021/mypalettes")
```

## Usage

### 1. Standard Palette (8 Colors)

You can access the raw vector of hex codes using `purple_morning`. This
is perfect for discrete scales with 8 or fewer categories.

``` r
library(mypalettes)
library(ggplot2)
#> Warning: package 'ggplot2' was built under R version 4.5.2

# Basic usage with scale_fill_manual
ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_manual(values = purple_morning) +
  theme_minimal() +
  labs(title = "Purple Morning Palette (Discrete)")
```

<img src="man/figures/README-example-1.png" width="100%" />

### 2. Interpolated Gradient

If you need a continuous gradient or more than 8 colors, use the helper
function `get_purple_morning(n)`.

``` r
# Generate a gradient with 100 colors
ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_gradientn(colors = get_purple_morning(n = 100)) +
  theme_minimal() +
  labs(title = "Purple Morning Gradient (Continuous)")
```

<img src="man/figures/README-gradient-1.png" width="100%" />

## Palettes

### Purple Morning 8

`#211d38`, `#2e2a4f`, `#3b405e`, `#60556e`, `#9a6278`, `#c7786f`,
`#cfa98a`, `#cdd4a5`

``` r
scales::show_col(purple_morning)
```

<img src="man/figures/README-show_palette-1.png" width="100%" />
