test_that("municipalities founded in the requested year are included", {
  d <- get_municipalities(2009, type = "data.frame")
  expect_true(all(c("Helsinki", "Vantaa", "Salo", "Raasepori") %in%
                    d$kunta_name_fi))
  # Statistics Finland: 348 municipalities in 2009
  expect_equal(nrow(d), 348)
  expect_false(any(duplicated(d$kunta_nro)))
  # 432 municipalities in 2005, as in data-raw/kunnat_2005.csv
  expect_equal(nrow(get_municipalities(2005, type = "data.frame")), 432)
})

test_that("missing geometries come from the most recent earlier instance", {
  g <- get_municipalities(2015, type = "sf")
  p <- sorvi::polygons1909_2009
  vantaa <- p[p$x == "http://www.yso.fi/onto/sapo/Vantaa(1972-2008)", ]
  expect_equal(nrow(vantaa), 1)
  expect_equal(sf::st_geometry(g[g$kunta_name_fi == "Vantaa", ])[[1]],
               sf::st_geometry(vantaa)[[1]])
})
