############################################################
#
# make.R: build the project
#
############################################################

source("analyses/download-data.R")

source("analyses/exo_quarto.r")

quarto::quarto_render("index.qmd")
