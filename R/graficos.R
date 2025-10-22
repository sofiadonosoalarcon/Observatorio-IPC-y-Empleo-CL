# Funciones para generación de gráficos

generar_grafico <- function(datos, output_path) {
  png(output_path)
  plot(datos)
  dev.off()
}
