plot_ursid<-function(data, x, y, color, fill){

  plot <- ggplot(nb_ecoregion2, aes(x=sci_name, y=nombre_ecoreg)) + 
  geom_col(aes(color=sci_name, fill=sci_name))+
  scale_colour_solarized('blue')+
  scale_fill_solarized('blue')+
  theme_classic()+
  theme(axis.line = element_line(linewidth = 1), 
        axis.text.x = element_text(size=16, angle = 45, hjust = 1), 
        axis.text.y = element_text(size=16), axis.title.y =element_text(size=15),
        axis.title.x =element_text(size=16),legend.position='none',
        strip.text = element_text(size = 16))
  
ggsave(plot, filename = here::here("output", "pipeline", "barplot_ursid.png"),
       height=7, width=7)
  
  return(file.path("output", "pipeline", "barplot_ursid.png"))
}


