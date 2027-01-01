test_that("rut_is_valid accepts common complete RUT formats", {
  # Valores sintéticos para verificar el cálculo, no identidades reales.
  expect_equal(
    rut_is_valid(c("12.345.678-5", "12345678-5", "123456785", "121-K", " 121-k ", "123456-0", "000000121K")),
    rep(TRUE, 7)
  )
  expect_equal(rut_is_valid(c(1236, 123456785)), c(TRUE, TRUE))
})

test_that("rut_is_valid rejects invalid checksums and malformed identifiers", {
  expect_equal(
    rut_is_valid(c("12345678-4", "121-0", "x12345678-5", "12..345.678-5", "12.34.567-5", "12-3-6", "K", "123.6", "NA")),
    rep(FALSE, 9)
  )
  expect_equal(rut_is_valid(c(-1, 123.6, Inf)), rep(FALSE, 3))
})

test_that("rut_is_valid returns missing values consistently and handles empty vectors", {
  expect_equal(rut_is_valid(c(NA_character_, "", "   ", "121-K")), c(NA, NA, NA, TRUE))
  expect_identical(rut_is_valid(character()), logical())
  expect_identical(rut_is_valid(NA_real_), NA)
})
