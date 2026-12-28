# Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
stop("Archivo histórico: configure una copia de trabajo antes de ejecutar.")

# Cargar las librerías necesarias
library(sf)
library(osmdata)
library(dplyr)
library(ggplot2)


# 1. Carga del shapefile
ruta_shapefile <- "RUTA_LOCAL/Tesis/Data/IDECA/Otros shape/TDesercionOfUPZ/TDesercionOfUPZ_12_2021.shp"
upz <- st_read(ruta_shapefile)
upz <- st_transform(upz, 4326)

# 2. Obtener datos de OSM
# Extraer las coordenadas de la UPZ para definir el área de búsqueda
bbox_upz <- st_bbox(upz)
bbox_upz
# Definir la función para obtener datos de OSM según la clave y valor
obtener_osm_datos <- function(key, value, bbox) {
  opq(bbox = bbox) %>%
    add_osm_feature(key = key, value = value) %>%
    osmdata_sf()
}

# Buscar estaciones de policía, cajeros automáticos y bancos
estaciones_policia <- obtener_osm_datos("amenity", "police", bbox_upz)
cajeros_automaticos <- obtener_osm_datos("amenity", "atm", bbox_upz)
bancos <- obtener_osm_datos("amenity", "bank", bbox_upz)

# Si quieres ver, por ejemplo, los datos de los bancos
print(bancos$osm_points)


setwd("RUTA_LOCAL/Tesis/Data/Controles") 

policia_puntos <- estaciones_policia$osm_points%>%select(amenity, name)%>%st_transform(4326)
ATM_puntos <- cajeros_automaticos$osm_points%>%select(amenity, name)%>%st_transform(4326)
Bancos_puntos <- bancos$osm_points%>%select(amenity, name)%>%st_transform(4326)

Bancos_puntos

st_write(policia_puntos, "Espacial//CAIs1.shp", delete_layer = TRUE)
st_write(ATM_puntos, "Espacial//ATM1.shp", delete_layer = TRUE)
st_write(Bancos_puntos, "Espacial//Bancos1.shp", delete_layer = TRUE)

# Crear el gráfico
ggplot() +
  geom_sf(data = upz, fill = 'blue', alpha = 0.3) + # Dibujar la UPZ
  geom_sf(data = policia_puntos, color = 'red') + # Dibujar las estaciones de policía
  labs(title = "Estaciones de policía en la UPZ", x = "Longitud", y = "Latitud") +
  theme_minimal()
