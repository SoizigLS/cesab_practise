count_ecoregion<-function (data){
data |> 
  dplyr::group_by(species_id, sci_name, ecoregion) |> 
  dplyr::group_by(species_id,sci_name) |> 
  dplyr::summarise(nombre_ecoreg = dplyr::n_distinct(ecoregion))

}


