# Map over leaves of multiple nested lists

Map over leaves of multiple nested lists

## Usage

``` r
list_pmap(.l, .f, ..., .progress = FALSE)
```

## Arguments

- .l:

  A list of nested lists.

- .f:

  A function, formula, or function-like object coercible by
  [`rlang::as_function()`](https://rlang.r-lib.org/reference/as_function.html).
  Additional arguments supplied through `...` are passed on to `.f`.

- ...:

  Additional arguments passed to `.f`.

- .progress:

  Whether to show a progress

  Use TRUE to turn on a basic progress, use a string to give it a name,
  or use a list to customize the progress bar (see
  [`?cli::cli_progress_bar`](https://cli.r-lib.org/reference/cli_progress_bar.html)
  and
  https://cli.r-lib.org/articles/progress-advanced.html#cli_progress_bar
  for details).

## Value

A base `list` (class `"list"`) mirroring the structure of the nested
lists in `.l`. Names come from the longest list in `.l`. Each leaf holds
the value returned by `.f` when called with the corresponding leaves of
every list in `.l`, in the order of the elements of `.l`, plus any
arguments in `...`. The returned elements may therefore have any class.

If the elements of `.l` are leaves rather than lists, the value returned
by `.f` is returned directly.

## See also

Other lstrrr-purrrlike:
[`list_filter()`](https://exceret.github.io/lstrrr/reference/list_filter.md),
[`list_flatten()`](https://exceret.github.io/lstrrr/reference/list_flatten.md),
[`list_imap()`](https://exceret.github.io/lstrrr/reference/list_imap.md),
[`list_iwalk()`](https://exceret.github.io/lstrrr/reference/list_iwalk.md),
[`list_map()`](https://exceret.github.io/lstrrr/reference/list_map.md),
[`list_map2()`](https://exceret.github.io/lstrrr/reference/list_map2.md),
[`list_modify_if()`](https://exceret.github.io/lstrrr/reference/list_modify_if.md),
[`list_pwalk()`](https://exceret.github.io/lstrrr/reference/list_pwalk.md),
[`list_walk()`](https://exceret.github.io/lstrrr/reference/list_walk.md),
[`list_walk2()`](https://exceret.github.io/lstrrr/reference/list_walk2.md)

## Examples

``` r
x <- list(
  a = 1,
  b = list(
    x = 1,
    y = list(i = 1, j = 2)
  )
)
list_pmap(list(x, x, x), \(x, y, z) (x + y) * z)
#> $a
#> [1] 2
#> 
#> $b
#> $b$x
#> [1] 2
#> 
#> $b$y
#> $b$y$i
#> [1] 2
#> 
#> $b$y$j
#> [1] 8
#> 
#> 
#> 
```
