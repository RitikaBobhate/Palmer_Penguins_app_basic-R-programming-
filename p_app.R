library(shiny)
library(palmerpenguins)
library(ggplot2)
library(randomForest)

# Loading and cleaning the data
data <- na.omit(penguins)
features <- c("bill_length_mm", "bill_depth_mm", "flipper_length_mm", "body_mass_g")

# Training the model
rf_model <- randomForest(species ~ ., data = data[, c("species", features)], ntree = 100)

# Calculating accuracy
predicted_species <- predict(rf_model, data[, features])
accuracy <- mean(predicted_species == data$species)

#  UI
ui <- fluidPage(
  titlePanel("🐧 Penguin Species Predictor"),
  
  sidebarLayout(
    sidebarPanel(
      sliderInput("bill_length", "Bill Length (mm)", min = 32, max = 60, value = 45),
      sliderInput("bill_depth", "Bill Depth (mm)", min = 13, max = 22, value = 17),
      sliderInput("flipper_length", "Flipper Length (mm)", min = 170, max = 230, value = 200),
      sliderInput("body_mass", "Body Mass (g)", min = 2700, max = 6300, value = 4000)
    ),
    
    mainPanel(
      h4("Prediction:"),
      verbatimTextOutput("prediction"),
      
      h4("Model Accuracy:"),
      verbatimTextOutput("model_accuracy"),
      
      h4("Visual Position:"),
      plotOutput("penguin_plot")
    )
  )
)

#  Server
server <- function(input, output) {
  
  input_data <- reactive({
    data.frame(
      bill_length_mm = input$bill_length,
      bill_depth_mm = input$bill_depth,
      flipper_length_mm = input$flipper_length,
      body_mass_g = input$body_mass
    )
  })
  
  output$prediction <- renderPrint({
    pred <- predict(rf_model, input_data())
    paste("Predicted species is:", pred)
  })
  
  output$model_accuracy <- renderPrint({
    paste(round(accuracy * 100, 2), "%")
  })
  
  output$penguin_plot <- renderPlot({
    ggplot(data, aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
      geom_point(alpha = 0.6) +
      geom_point(data = input_data(), aes(x = flipper_length_mm, y = body_mass_g), 
                 color = "black", shape = 17, size = 4) +
      theme_minimal() +
      labs(title = "Your Penguin in the Species Space",
           x = "Flipper Length (mm)",
           y = "Body Mass (g)")
  })
}


shinyApp(ui = ui, server = server)
