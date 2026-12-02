library(targets)
library(tarchetypes)

tar_source()

list(

  # Make the workflow depends on the raw data file
  tar_target(name = raw_data_ecoregion, command = here::here("data", "wildfinder","wildfinder-ecoregions_list.csv"), 
             format = "file"), 
  
  tar_target(name = raw_data_species, command = here::here("data", "wildfinder","wildfinder-ecoregions_species.csv"), 
             format = "file"), 
  
  tar_target(name = raw_data_mammals, command = here::here("data", "wildfinder","wildfinder-mammals_list.csv"), 
             format = "file"), 
  
  # Read the data and return a data.frame
  tar_target(name = data_ecoregion, command = read.csv(raw_data_ecoregion)),

  # Read the data and return a data.frame
  tar_target(name = data_species, command = read.csv(raw_data_species)),

  # Read the data and return a data.frame
  tar_target(name = data_mammals, command = read.csv(raw_data_mammals)),

  # Filter the mammals table
  tar_target(name=ursids, data_mammals |> dplyr::filter(family=="Ursidae")),

  # join the species id
  tar_target(join1, ursids |> dplyr::left_join(data_species, by = "species_id")),

  # join all including ecoregions
  tar_target(tab_all, join1 |> dplyr::left_join(data_ecoregion, by = "species_id")),

  # count number of ecoregion by species
  tar_target(nb_ecoregion, count_ecoregion(tab_all), format = "file"),

  # plot ursid
  tar_target(barplot_ursid, plot_ursid(nb_ecoregion, sci_name, nombre_ecoreg, sci_name, sci_name), format = "file")

  tarchetypes::tar_quarto(report, "target_test.qmd")

)