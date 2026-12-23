# HFC dashboard

A Quarto dashboard about the 18 hydrofluorocarbons (HFCs) regulated under the American Innovation and Manufacturing (AIM) Act and the Kigali Amendment to the Montreal Protocol. It covers uses, global warming potentials (GWPs, the carbon dioxide equivalent or CO2e factors), production pathways, and phasedown schedules.

## How to render

From the project folder, run this in a terminal:

    quarto render reports/hfc_dashboard.qmd

The result is a single self-contained file, `reports/hfc_dashboard.html`, which you can open in any browser or email to a colleague.

## Publishing to the website

This folder lives inside the website repo. Its name starts with an underscore, so the site build ignores it. To update the copy on the site, render the dashboard as above, then copy `reports/hfc_dashboard.html` to `../dataviz/hfc_dashboard.html` and render the site.

## R packages used

tidyverse (which supplies dplyr, ggplot2, readr, stringr, and purrr), bslib, htmltools, fontawesome, scales, svglite, and jsonlite. The `gt` and `janitor` packages are not required here, but they could replace the custom table code and the column cleaning if you prefer them.

## Updating the data

Every number on the dashboard comes from a CSV file in `data-raw/`. Edit the file, then render again. The file `hfc_feedstocks.csv` has unquoted commas in the first field of two rows, and the setup chunk repairs this when it reads the file. Re-saving the file with quoted fields would make that repair unnecessary.

## Folder layout

- `reports/` holds the dashboard source and rendered output.
- `R/` holds helper functions and the ggplot theme.
- `styles/` holds the SCSS theme layered on the Bootswatch darkly theme.
- `data-raw/` holds the source CSV files.
