plot_ursid<-function(data){
library(ggplot2)
library(ggthemes)
  
  plot_u <- ggplot(data, aes(x = sci_name, y = nombre_ecoreg)) + 
  geom_col(aes(color = sci_name, fill = sci_name))+
  scale_colour_solarized('blue')+
  scale_fill_solarized('blue')+
  theme_classic()+
  theme(axis.line = element_line(linewidth = 1), 
        axis.text.x = element_text(size=16, angle = 45, hjust = 1), 
        axis.text.y = element_text(size=16), axis.title.y =element_text(size=15),
        axis.title.x =element_text(size=16),legend.position='none',
        strip.text = element_text(size = 16))

  # Sauvegarde du graphique
  output_file <- here::here(
    "output", "pipeline", "barplot_ursid.png")

ggsave(plot=plot_u, filename = output_file,
       height=7, width=7, dpi=300)


return(output_file)

}


