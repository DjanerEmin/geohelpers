test_that("path_date() finds dates in different formats", {
  expect_equal(
    path_date(c(
      "a/S2A_T31CDE_20190626T102031_R065.tif", "ndvi_2020-01-31.tif",
      "x_2020_02_29_y.tif", "20200101.tif", "X20190626T102031"
    )),
    as.Date(c("2019-06-26", "2020-01-31", "2020-02-29", "2020-01-01", "2019-06-26"))
  )
})

test_that("path_date() ignores folders, impossible dates and other numbers", {
  expect_equal(path_date("20180101/S2A_20190626T102031.tif"), as.Date("2019-06-26"))
  x <- c("no_date.tif", "x_20191399.tif", "x_20190231.tif", "x_1201901015.tif", NA)
  expect_true(all(is.na(path_date(x))))
  # mixed separators are not a date
  expect_true(is.na(path_date("x_2019-01_05.tif")))
})

test_that("path_date() returns the time", {
  x <- path_date(c("S2A_20190626T102031.tif", "a_20190626.tif"), datetime = TRUE)
  expect_equal(x, as.POSIXct(c("2019-06-26 10:20:31", "2019-06-26 00:00:00"), tz = "UTC"))
})

test_that("path_tile() finds the tile anywhere in the name", {
  expect_equal(
    path_tile(c(
      "S2A_T31CDE_20190626T102031.tif", "T31CDE_2019.tif", "31CDE.tif",
      "S2A_MSIL2A_20190626T102031_N0212_R065_T01CDE_20190626T1.SAFE"
    )),
    c("T31CDE", "T31CDE", "T31CDE", "T01CDE")
  )
  # zone 61, letters I and O, and part of a longer word do not exist
  expect_true(all(is.na(path_tile(c("T61CDE.tif", "T32IBC.tif", "T32AOC.tif", "XT31CDEF.tif")))))
})

test_that("path_decompose() and path_compose() are inverse", {
  x <- c("foo/bar.ext", "long/path/foo/baz.tar.gz", "noext", "a.tif")
  expect_equal(path_compose(path_decompose(x)), x)
  expect_equal(path_decompose(x)$ext, c("ext", "gz", "", "tif"))
})

test_that("path_extract() returns parts of the name", {
  x <- c("p_q/a_b_c.tif", "a_b.tif")
  expect_equal(path_extract(x), c("a", "a"))
  expect_equal(path_extract(x, 3), c("c", NA))
  expect_equal(path_extract("a-b.tif", 2, sep = "-"), "b")
})

test_that("path_insert() inserts after the position", {
  x <- "path/file_name.ext"
  expect_equal(path_insert(x, "foo", 1), "path/file_foo_name.ext")
  expect_equal(path_insert(x, "foo", 0), "path/foo_file_name.ext")
  expect_equal(path_insert(x, "foo", 2), "path/file_name_foo.ext")
  expect_equal(path_insert(x, "foo"), "path/file_name_foo.ext")
  expect_equal(path_insert(c("a.b_c.tif", "d.tif"), "x", 1, sep = "."), c("a.x.b_c.tif", "d.x.tif"))
})

test_that("files are found", {
  folder <- local_folder()
  path_create(c("a", "b/c"), folder)
  expect_true(all(fs::dir_exists(fs::path(folder, c("a", "b/c")))))
  fs::file_create(fs::path(folder, c("a/x.tif", "b/c/y.TIFF", "a/z_tif", "a/x.tif.aux.xml")))

  expect_setequal(fs::path_file(path_tifs(folder)), c("x.tif", "y.TIFF"))
  expect_equal(as.character(fs::path_file(path_tifs(folder, "x\\.tif"))), "x.tif")
  expect_equal(as.character(fs::path_file(path_tifs(folder, "x\\.tif", negate = TRUE))), "y.TIFF")
})

test_that("path_s2() filters by tile and date, limits included", {
  folder <- local_folder()
  f <- c(
    "S2A_T31CDE_20200630T101010.tif", "S2A_T31CDE_20200131T101010.tif",
    "S2A_T33CDE_20200630T101010.tif", "dem.tif"
  )
  fs::file_create(fs::path(folder, f))
  name <- \(x) as.character(fs::path_file(x))

  expect_equal(name(path_s2(folder, "31cde")), f[2:1])
  expect_equal(name(path_s2(folder, "T31CDE", from = "2020-06-30", to = "2020-06-30")), f[1])
  expect_length(path_s2(folder, "T31CDE", from = "2021-01-01"), 0)
  expect_length(path_s2(folder), 4)
  expect_error(path_s2(fs::path(folder, "nothing")), "does not exist")
})
