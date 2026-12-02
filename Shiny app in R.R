
library(shiny)
library(leaflet)
library(dplyr)

# USGS earthquake data source
feed_url <- "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/2.5_day.geojson"

# Function to download earthquake data
get_earthquakes <- function() {
  
  data <- fromJSON(feed_url, simplifyVector = FALSE)
  
  features <- data$features
  
  earthquakes <- do.call(rbind, lapply(features, function(event) {
    
    p <- event$properties
    coords <- event$geometry$coordinates
    
    data.frame(
      id = event$id,
      magnitude = p$mag,
      place = p$place,
      time = as.POSIXct(
        p$time / 1000,
        origin = "1970-01-01",
        tz = "UTC"
      ),
      longitude = coords[[1]],
      latitude = coords[[2]],
      depth = coords[[3]],
      magnitude_type = p$magType,
      status = p$status
    )
  }))
  
  earthquakes
}


ui <- fluidPage(
  
  titlePanel("Global Earthquake Monitoring Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      actionButton("refresh", "Refresh Data"),
      
      br(), br(),
      
      downloadButton("download", "Download Earthquake Data"),
      
      br(), br(),
      
      textOutput("last_updated")
    ),
    
    mainPanel(
      
      h3("Earthquake Summary"),
      textOutput("total"),
      textOutput("average"),
      textOutput("strongest"),
      
      h3("Global Earthquake Map"),
      leafletOutput("map", height = "500px"),
      
      h3("Earthquake Records"),
      DTOutput("table")
    )
  )
)

# Server
server <- function(input, output, session) {
  
  earthquake_data <- reactiveVal(get_earthquakes())
  
  # Refresh data when button is clicked
  observeEvent(input$refresh, {
    earthquake_data(get_earthquakes())
  })
  
  # Automatic refresh every hour
  observe({
    invalidateLater(60 * 60 * 1000, session)
    earthquake_data(get_earthquakes())
  })
  
  output$total <- renderText({
    paste("Total earthquakes:", nrow(earthquake_data()))
  })
  
  output$average <- renderText({
    paste(
      "Average magnitude:",
      round(mean(earthquake_data()$magnitude, na.rm = TRUE), 2)
    )
  })
  
  output$strongest <- renderText({
    paste(
      "Strongest earthquake:",
      max(earthquake_data()$magnitude, na.rm = TRUE)
    )
  })
  
  output$last_updated <- renderText({
    paste("Last updated:", Sys.time())
  })
  
  output$map <- renderLeaflet({
    
    df <- earthquake_data()
    
    leaflet(df) %>%
      addTiles() %>%
      addCircleMarkers(
        lng = ~longitude,
        lat = ~latitude,
        radius = ~magnitude * 2,
        color = ~ifelse(magnitude >= 4, "red",
                        ifelse(magnitude >= 3, "orange", "green")),
        stroke = FALSE,
        fillOpacity = 0.7,
        popup = ~paste0(
          "<b>Location:</b> ", place,
          "<br><b>Magnitude:</b> ", magnitude,
          "<br><b>Depth:</b> ", depth, " km",
          "<br><b>Time:</b> ", time
        )
      )
  })
  
  output$table <- renderDT({
    datatable(
      earthquake_data(),
      options = list(pageLength = 10),
      rownames = FALSE
    )
  })
  
  output$download <- downloadHandler(
    
    filename = function() {
      paste("earthquakes-", Sys.Date(), ".csv", sep = "")
    },
    
    content = function(file) {
      write.csv(earthquake_data(), file, row.names = FALSE)
    }
  )
}

# Run application
shinyApp(ui = ui, server = server)

actionButton("refresh", "Refresh Data")
actionButton("refresh", "Refresh Data")
sidebarPanel(
  
  actionButton("refresh", "Refresh Data"),
  
  br(), br(),
  
  downloadButton("download", "Download Earthquake Data"),
  
  br(), br(),
  
  textOutput("last_updated")
),