# Funciones para cargar datos
obtener_link_por_key <- function(key) {
  library(jsonlite)
  links <- fromJSON("data/links.json")
  url <- links$links[[which(sapply(links$links, function(x) x$key == key))]]$url
  return(url)
}

cargar_ipc <- function(ruta = obtener_link_por_key("ipc")) {
  ipc <- read.csv(ruta, stringsAsFactors = FALSE)
  return(ipc)
}

cargar_empleo <- function(ruta = obtener_link_por_key("mercado_laboral")) {
  empleo <- read.csv(ruta, stringsAsFactors = FALSE)
  return(empleo)
}
