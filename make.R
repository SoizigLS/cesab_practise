############################################################
#
# make.R: build the project
#
############################################################

## Load function ----
pak::local_install_deps()
devtools::load_all()

# ça remplace un peu local_install_deps() si on utilise renv
#remotes::install_deps()

# on download les data
source("analyses/download-data.R")

# ---- project execution via target
targets::tar_config_set(
  store  = "output/pipeline/",
  script = "analyses/pipeline.R"
)

# on lance tar_target
tar_target()


# version a la mano
source("analyses/exo_quarto.r")
quarto::quarto_render("index.qmd")


