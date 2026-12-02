############################################################
#
# make.R: build the project
#
############################################################

## Load function ----
#pak::local_install_deps()
devtools::load_all()

source("analyses/download-data.R")

tar_target()

# ---- project execution
targets::tar_config_set(
  store  = "output/pipeline/",
  script = "analyses/pipeline.R"
)


source("analyses/exo_quarto.r")

quarto::quarto_render("index.qmd")


