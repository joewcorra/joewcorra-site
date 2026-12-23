# ggplot2 theme that matches the dark dashboard cards

HFC_FONT <- "IBM Plex Sans"

#' Dark, transparent-background ggplot2 theme for the HFC dashboard
#'
#' @param base_size Base font size in points.
theme_hfc <- function(base_size = 12) {
  sky <- HFC_COLORS[["sky"]]
  sky_dim <- HFC_COLORS[["sky_dim"]]
  hairline <- "#DCE8F033"

  ggplot2::theme_minimal(base_size = base_size, base_family = HFC_FONT) +
    ggplot2::theme(
      text = ggplot2::element_text(colour = sky),
      axis.text = ggplot2::element_text(colour = sky_dim),
      axis.title = ggplot2::element_text(colour = sky_dim, size = base_size - 1),
      plot.background = ggplot2::element_rect(fill = NA, colour = NA),
      panel.background = ggplot2::element_rect(fill = NA, colour = NA),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major.y = ggplot2::element_blank(),
      panel.grid.major.x = ggplot2::element_line(colour = hairline, linewidth = 0.3),
      strip.placement = "outside",
      strip.text.y.left = ggplot2::element_text(
        angle = 0,
        hjust = 1,
        face = "bold",
        colour = sky
      ),
      strip.text.x = ggplot2::element_text(face = "bold", colour = sky),
      legend.position = "bottom",
      legend.text = ggplot2::element_text(colour = sky_dim),
      legend.title = ggplot2::element_text(colour = sky_dim),
      plot.margin = ggplot2::margin(6, 12, 6, 6)
    )
}
