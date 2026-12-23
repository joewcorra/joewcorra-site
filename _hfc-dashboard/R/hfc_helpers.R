# Shared helpers for the HFC dashboard (colours, chemical formatting, HTML builders)

# ---- Palette ----

# Same colours as the standalone HFC infographic
HFC_COLORS <- c(
  bg_deep = "#0B1929",
  bg_mid  = "#14283D",
  sky     = "#DCE8F0",
  sky_dim = "#8FA7BC",
  teal    = "#4FA9A0",
  amber   = "#E8A23D",
  ember   = "#D9483A",
  steel   = "#5B8DB8",
  violet  = "#A58FD1"
)

# Range of global warming potentials mapped onto the colour gradient
HFC_GWP_RANGE <- c(50, 15000)

# Fixed display order for use categories
USE_ORDER <- c(
  "Refrigeration & air conditioning",
  "Foam blowing",
  "Fire suppression",
  "Aerosols & medical",
  "Electronics & specialty",
  "Limited documented use"
)

# ---- Colour scale ----

#' Map global warming potentials onto the teal-amber-ember gradient
#'
#' @param gwp Numeric vector of 100-year global warming potentials.
#' @return Character vector of hex colours, interpolated on a log10 scale.
map_gwp_to_color <- function(gwp) {
  gradient <- scales::pal_gradient_n(
    colours = unname(HFC_COLORS[c("teal", "amber", "ember")])
  )

  gwp |>
    log10() |>
    scales::rescale(from = log10(HFC_GWP_RANGE)) |>
    gradient()
}

# ---- Chemical text ----

#' Add HTML subscripts to chemical formulas
#'
#' Digits that follow a letter or a closing bracket become subscripts, so
#' "CH2F2" becomes "CH<sub>2</sub>F<sub>2</sub>" but "HFC-134a" is unchanged.
#'
#' @param x Character vector of formulas or substance labels.
#' @return Character vector containing HTML.
add_subscripts <- function(x) {
  stringr::str_replace_all(x, "(?<=[A-Za-z)])(\\d+)", "<sub>\\1</sub>")
}

# ---- HTML builders ----

#' Build one rounded label ("chip") for a chemical name
#'
#' @param label Text to show; formulas get subscripts.
#' @param chip_class One or more CSS classes that set the chip colour.
make_chip <- function(label, chip_class = "chip-neutral") {
  htmltools::span(
    class = paste("chip", chip_class),
    htmltools::HTML(add_subscripts(label))
  )
}

#' Build a plain HTML table from a data frame
#'
#' Columns may be character, numeric, or list columns holding htmltools
#' objects. Column names become the header labels.
#'
#' @param data Data frame whose cells are already formatted for display.
#' @param class CSS class for the table element.
html_table <- function(data, class = "hfc-table") {
  header <- htmltools::tags$tr(
    purrr::map(names(data), \(label) htmltools::tags$th(label))
  )

  rows <- purrr::pmap(
    data,
    \(...) htmltools::tags$tr(
      purrr::map(list(...), \(cell) htmltools::tags$td(cell))
    )
  )

  htmltools::div(
    class = "table-wrap",
    htmltools::tags$table(
      class = class,
      htmltools::tags$thead(header),
      htmltools::tags$tbody(rows)
    )
  )
}

# ---- Plots as inline SVG ----

#' Draw a ggplot as inline SVG so it uses the page fonts and scales to its card
#'
#' @param plot A ggplot object.
#' @param width,height Drawing size in inches (sets the aspect ratio).
#' @param id Unique id string; keeps the SVG's internal CSS from clashing
#'   with other plots on the same page.
plot_to_svg <- function(plot, width = 9, height = 6, id) {
  capture_svg <- svglite::svgstring(
    width = width,
    height = height,
    standalone = FALSE,
    fix_text_size = FALSE,
    id = id
  )
  print(plot)
  grDevices::dev.off()

  # Drop the device's white background rectangle so the card colour shows through
  svg_text <- as.character(capture_svg()) |>
    stringr::str_remove(stringr::fixed(
      "<rect width='100%' height='100%' style='stroke: none; fill: #FFFFFF;'/>"
    ))

  htmltools::div(class = "hfc-svg", htmltools::HTML(svg_text))
}

# ---- Data downloads ----

#' Build a download link that carries the CSV inside the page
#'
#' Keeps the dashboard a single self-contained HTML file.
#'
#' @param data Data frame to export.
#' @param filename File name offered to the reader.
#' @param label Link text.
csv_download_link <- function(data, filename, label = filename) {
  csv_text <- readr::format_csv(data)
  encoded <- jsonlite::base64_enc(charToRaw(csv_text))

  htmltools::tags$a(
    class = "download-link",
    href = paste0("data:text/csv;base64,", encoded),
    download = filename,
    label
  )
}
