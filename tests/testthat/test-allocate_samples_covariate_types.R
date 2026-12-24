test_that("allocate_samples accepts an ordered factor covariate as categorical", {
  set.seed(123)
  toy_data <- simulate_data(n_samples = 50, block_size = 1)
  toy_data$sex_ordered <- factor(toy_data$sex, ordered = TRUE)

  expect_output(
    result <- allocate_samples(
      data = toy_data,
      id_column = "sample_id",
      method = "simulated_annealing",
      covariates = c("age_at_baseline", "sex_ordered"),
      batch_size = 10,
      iterations = 10,
      plot_convergence = FALSE
    ),
    "Covariate: sex_ordered - categorical"
  )

  # The ordered factor is tested like any other factor covariate
  expect_true("sex_ordered" %in% result$results$covariate)
  expect_false(is.na(result$results$p_value[result$results$covariate == "sex_ordered"]))
})
