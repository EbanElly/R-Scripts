library(terra)
library(geodata)
library(sf)
library(ggplot2)


tz <- geodata::gadm(country = "TZA", level = 0, path = tempdir())

dem <- elevation_30s(country = "TZA", path = tempdir())

dem

plot(dem)

dem_tz <- terra::crop(dem, tz)
dem_tz <- terra::mask(dem_tz, tz)

plot(dem_tz)

dem_df <- as.data.frame(dem_tz, xy = TRUE)
colnames(dem_df)[3] <- "elevation"

ggplot(dem_df) + 
  geom_raster(aes(x = x, y = y, fill = elevation)) + 
  scale_fill_viridis_c() + 
  coord_fixed() + 
  theme_void() + 
  ggtitle("Elevation Map of Tz")

terra::writeRaster(
  dem_tz,
  filename = "tanzania_elevation.tif",
  filetype = "GTiff",
  overwrite = TRUE
)

getwd()

crs(dem_tz)
ext(dem_tz)
