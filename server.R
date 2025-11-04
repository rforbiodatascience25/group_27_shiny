library("shiny")
source("app_functions.R")

# Define the Server (Backend)
server <- function(input, output) {
  output$dna <- renderText({
    gene_dna(length = input$n_bases, base_probs = c(input$prob_A, input$prob_T, input$prob_C, input$prob_G))
  })
  output$rna <- renderText({
    transcribe_dna(dna = input$dna)
  })
  output$protein <- renderText({
    translate_rna(rna = input$rna)
  })
  output$freqplot <- renderPlot({
      # count frequencies
      freq <- base_freqs(input$dna)
      # make bar plot
      barplot(height = freq$Freq,
              names.arg = freq$dna_vec,
              col = c("skyblue", "salmon", "lightgreen", "khaki"),
              ylim = c(0, max(freq$Freq) + 1),
              main = "Base Frequency",
              ylab = "Count",
              xlab = "Base")
    })
}

