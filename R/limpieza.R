# Funciones para limpieza de datos

limpiar_datos <- function(datos) {
  # Ejemplo: eliminar filas con NA
  datos_limpios <- na.omit(datos)
  return(datos_limpios)
}

# Limpieza y transformación específica para el IPC
limpiar_ipc <- function(ipc) {
  # Mostrar estructura y primeras filas
  print("Estructura del dataset IPC:")
  print(str(ipc))
  print("Primeras filas:")
  print(head(ipc, 10))

  # Eliminar columnas irrelevantes (ajusta según tu dataset)
  ipc <- subset(ipc, select = -c(columna1, columna2))

  # Renombrar columnas si es necesario
  names(ipc)[names(ipc) == "nombre_viejo"] <- "nombre_nuevo"

  # Convertir variables a tipo adecuado (ejemplo: fechas)
  ipc$fecha <- as.Date(ipc$fecha, format = "%Y-%m-%d")

  # Eliminar filas con NA
  ipc <- na.omit(ipc)

  return(ipc)
}
