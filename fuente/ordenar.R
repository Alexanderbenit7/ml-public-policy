# Quarto lo ejecuta solo, después de cada render.
# Trae a esta carpeta los "_files" para que en diapositivas/ queden solo los PDF.
sobrantes <- list.files("../diapositivas", pattern = "_files$", full.names = TRUE)
for (carpeta in sobrantes) {
  unlink(basename(carpeta), recursive = TRUE)
  file.rename(carpeta, basename(carpeta))
}
