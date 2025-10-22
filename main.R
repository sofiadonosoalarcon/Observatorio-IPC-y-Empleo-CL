# Script principal del proyecto modular

# Cargar funciones
source("R/carga_datos.R")
source("R/limpieza.R")
source("R/analisis.R")
source("R/graficos.R")

# Cargar datos IPC y Empleo
ipc <- cargar_ipc()
empleo <- cargar_empleo()

# Limpiar datos (puedes personalizar según tus necesidades)
ipc_limpio <- limpiar_datos(ipc)
empleo_limpio <- limpiar_datos(empleo)

# Analizar datos
cat("Resumen IPC:\n")
print(analizar_datos(ipc_limpio))

cat("\nResumen Empleo:\n")
print(analizar_datos(empleo_limpio))

# Puedes agregar aquí la generación de gráficos específicos
# generar_grafico(ipc_limpio, "output/grafico_ipc.png")
# generar_grafico(empleo_limpio, "output/grafico_empleo.png")

cat("Ejecución finalizada. Resultados en output/\n")
