library(shiny)
library(leaflet)
library(sf)
origen_default=st_as_sf(as.data.frame(x = list(-98.7359194, 20.1219153),col.names =  c("long","lat")) ,coords = c("long","lat")) |> st_set_crs(st_crs("EPSG:4326")) 

ui <- fluidPage(
  leafletOutput('map_leaflet')
  
)
server <- function(input, output, session) {
  output$map_leaflet=renderLeaflet({
    #Mapa con marker por default
    leaflet() |> addTiles() |> 
      addMarkers(data=origen_default,options = markerOptions(draggable = TRUE),layerId = 1)
  })
  observe({
    print(input$map_leaflet_marker_dragend)
  })
}
shinyApp(ui, server)
