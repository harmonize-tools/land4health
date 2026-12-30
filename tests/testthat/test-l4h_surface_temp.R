test_that("l4h_surface_temp rejects invalid date format", {
  expect_error(
    l4h_surface_temp("invalid", "2020-12-31", tiny_poly),
    "YYYY-MM-DD"
  )
})

test_that("l4h_surface_temp rejects invalid to date format", {
  expect_error(
    l4h_surface_temp("2020-01-01", "invalid", tiny_poly),
    "YYYY-MM-DD"
  )
})

test_that("l4h_surface_temp rejects reversed dates", {
  expect_error(
    l4h_surface_temp("2020-12-31", "2020-01-01", tiny_poly),
    "greater than or equal"
  )
})

test_that("l4h_surface_temp rejects non-sf region", {
  expect_error(
    l4h_surface_temp("2020-01-01", "2020-12-31", data.frame(x = 1)),
    "Invalid.*region"
  )
})

test_that("l4h_surface_temp rejects invalid band", {
  expect_error(
    l4h_surface_temp("2020-01-01", "2020-12-31", tiny_poly, band = "invalid"),
    "should be one of"
  )
})

test_that("l4h_surface_temp validates by argument", {
  expect_error(
    l4h_surface_temp("2020-01-01", "2020-12-31", tiny_poly, by = "weekly"),
    "should be one of"
  )
})

test_that("l4h_surface_temp band=day flow works with mocked GEE", {
  skip_if_not_installed("withr")
  skip_if_not(reticulate::py_module_available("ee"), "earthengine-api Python module not available")

  mock_ee <- .make_mock_ee()
  assign("ee", mock_ee, envir = globalenv())
  on.exit(rm("ee", envir = globalenv()), add = TRUE)

  with_mocked_bindings(
    `check_ee_initialized` = function() invisible(NULL),
    `check_representativity` = function(...) invisible(TRUE),
    `l4h_ee_extract` = function(...) {
      dplyr::tibble(
        id = 1L,
        X2020_01_01 = 25.0,
        geometry = tiny_poly$geometry[1]
      )
    },
    `l4h_to_eedate` = function(x) as.character(as.numeric(as.Date(x, origin = "1970-01-01")) * 86400000),
    {
      result <- l4h_surface_temp(
        "2020-01-01", "2020-01-01", tiny_poly,
        band = "day", sf = TRUE, quiet = TRUE, force = TRUE
      )
      expect_s3_class(result, "tbl_df")
      expect_true("date" %in% names(result))
    }
  )
})

test_that("l4h_surface_temp band=night flow works with mocked GEE", {
  skip_if_not_installed("withr")
  skip_if_not(reticulate::py_module_available("ee"), "earthengine-api Python module not available")

  mock_ee <- .make_mock_ee()
  assign("ee", mock_ee, envir = globalenv())
  on.exit(rm("ee", envir = globalenv()), add = TRUE)

  with_mocked_bindings(
    `check_ee_initialized` = function() invisible(NULL),
    `check_representativity` = function(...) invisible(TRUE),
    `l4h_ee_extract` = function(...) {
      dplyr::tibble(
        id = 1L,
        X2020_01_01 = 15.0
      )
    },
    `l4h_to_eedate` = function(x) as.character(as.numeric(as.Date(x, origin = "1970-01-01")) * 86400000),
    {
      result <- l4h_surface_temp(
        "2020-01-01", "2020-01-01", tiny_poly,
        band = "night", sf = FALSE, quiet = TRUE, force = TRUE
      )
      expect_s3_class(result, "tbl_df")
      expect_true("date" %in% names(result))
    }
  )
})

test_that("l4h_surface_temp by=year flow works with mocked GEE", {
  skip_if_not_installed("withr")
  skip_if_not(reticulate::py_module_available("ee"), "earthengine-api Python module not available")

  mock_ee <- .make_mock_ee()
  assign("ee", mock_ee, envir = globalenv())
  on.exit(rm("ee", envir = globalenv()), add = TRUE)

  with_mocked_bindings(
    `check_ee_initialized` = function() invisible(NULL),
    `check_representativity` = function(...) invisible(TRUE),
    `l4h_ee_extract` = function(...) {
      dplyr::tibble(
        id = 1L,
        X2020 = 25.0,
        X2021 = 26.0,
        geometry = tiny_poly$geometry[1]
      )
    },
    `l4h_to_eedate` = function(x) {
      e <- new.env(parent = emptyenv())
      e$advance <- function(...) e
      e
    },
    {
      result <- l4h_surface_temp(
        "2020-01-01", "2021-12-31", tiny_poly,
        band = "day", by = "year", sf = TRUE, quiet = TRUE, force = TRUE
      )
      expect_s3_class(result, "tbl_df")
      expect_equal(result$date, as.Date(c("2020-01-01", "2021-01-01")))
      expect_true(all(result$variable == "LST-day-1km-yearly"))
    }
  )
})

test_that("l4h_surface_temp by=year informs when range is extended to whole years", {
  skip_if_not_installed("withr")
  skip_if_not(reticulate::py_module_available("ee"), "earthengine-api Python module not available")

  mock_ee <- .make_mock_ee()
  assign("ee", mock_ee, envir = globalenv())
  on.exit(rm("ee", envir = globalenv()), add = TRUE)

  with_mocked_bindings(
    `check_ee_initialized` = function() invisible(NULL),
    `check_representativity` = function(...) invisible(TRUE),
    `l4h_ee_extract` = function(...) dplyr::tibble(id = 1L, X2020 = 25.0),
    `l4h_to_eedate` = function(x) {
      e <- new.env(parent = emptyenv())
      e$advance <- function(...) e
      e
    },
    {
      # Partial range: informational note about whole calendar years
      expect_message(
        l4h_surface_temp(
          "2020-06-01", "2020-12-31", tiny_poly,
          by = "year", sf = FALSE, quiet = FALSE, force = TRUE
        ),
        "calendar years"
      )

      # quiet = TRUE suppresses the note
      expect_silent(
        l4h_surface_temp(
          "2020-06-01", "2020-12-31", tiny_poly,
          by = "year", sf = FALSE, quiet = TRUE, force = TRUE
        )
      )

      # Aligned full-year range stays silent even with quiet = FALSE
      expect_silent(
        l4h_surface_temp(
          "2020-01-01", "2020-12-31", tiny_poly,
          by = "year", sf = FALSE, quiet = FALSE, force = TRUE
        )
      )
    }
  )
})
