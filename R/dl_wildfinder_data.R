#' dl_wildfinder_data
#'
#' @param filename : nom du fichier a telecharger
#' @param path : chemin pour enregistrer les donnees
#'
#' @returns
#'
#' @export
#' @examples
#' 
dl_wildfinder_data <- function (filename, path = here::here("data", "wildfinder")) {

  base_url <-"https://raw.githubusercontent.com/rdatatoolbox/datarepo/refs/heads/main/data/wildfinder/"
  full_url <- paste0(base_url, filename)
  dest_file <- file.path(path, filename)

  utils::download.file(url = full_url, destfile = dest_file, mode = "wb")

  return(dest_file)
}

