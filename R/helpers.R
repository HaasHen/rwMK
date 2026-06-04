# Internal helper: classify trend
classify_trend <- function(p_value, sen_slope, alpha = 0.05) {
  if (is.na(p_value) || is.na(sen_slope)) {
    return(NA_character_)
  }

  if (p_value <= alpha && sen_slope > 0) {
    return("Increasing")
  }

  if (p_value <= alpha && sen_slope < 0) {
    return("Decreasing")
  }

  "No trend"
}
