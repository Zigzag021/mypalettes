#' Get Purple Morning Palette
#'
#' Retrieve the Purple Morning palette or create a gradient with n colors.
#'
#' @param n Integer, optional. The number of colors desired.
#'   If \code{NULL} (default), returns the original 8 colors.
#'   If provided, returns a gradient of \code{n} colors derived from the palette.
#'
#' @return A character vector of hex color codes.
#' @export
#' @examples
#' # Get the standard 8 colors
#' get_purple_morning()
#'
#' # Get a gradient of 20 colors
#' get_purple_morning(n = 20)
get_purple_morning <- function(n = NULL) {
  # Access the data saved in the package
  pal <- mypalettes::purple_morning

  if (is.null(n)) {
    return(pal)
  } else {
    # Create the interpolation function and generate n colors
    return(grDevices::colorRampPalette(pal)(n))
  }
}
