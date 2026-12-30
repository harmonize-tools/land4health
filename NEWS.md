# land4health 0.3.3

- Add `l4h_land_cover()` to extract annual [GLC-FCS30D](https://gee-community-catalog.org/tutorials/examples/glc_fcs30d_lulc) land-cover class areas
  (km2) for a region, with optional selection by class name or code.

- `l4h_surface_temp()` gains `by = "year"` to extract calendar-year LST aggregates.
  Following climate-science practice for an intensive variable, each year is reduced
  server-side with `stat` (mean by default) over quality-masked daily images — never a
  sum — and date ranges that do not align with calendar years are extended to whole
  calendar years so the annual value averages a complete seasonal cycle (with an
  informational note unless `quiet = TRUE`). The `"day"` option remains the default,
  so existing code is unaffected.
  
# land4health 0.3.2
- `l4h_era5land()` gains `band = "rh"` (relative humidity, %) derived
  server-side in Earth Engine from `temperature_2m` and
  `dewpoint_temperature_2m` via the Magnus formula (documented in Details).

- `l4h_era5land()` gains diurnal bands `"rh_day"`/`"rh_night"` (daytime and
  nighttime relative humidity, %) computed from `ECMWF/ERA5_LAND/HOURLY`.
  Day is 06:00-18:00 and night 18:00-06:00 in Peru time (PET, UTC-5);
  diurnal bands cannot be combined with `"rh"` or native bands in one call.

# land4health 0.3.1
- The documentation and package URL have been corrected when land4health starts up upon loading the package.
- Added the Wellcome funding badge to the pkgdown website (`_pkgdown.yml`).
- `Authors@R` in `DESCRIPTION` was updated to include the new contributor, with their role (`aut`) and ORCID identifier.

# land4health 0.3.0

- `l4h_era5land()` gains support for ERA5-Land climate variables
  (`"t2m"`, `"d2m"`, `"pr"`, `"soil"`, `"pet"`) at **daily** 
  or **monthly**.
  
- `l4h_surface_temp()` gains a `by` argument (`"day"`/`"month"`) to extract
  LST values at **daily** or **monthly** resolution. When `by = "month"`,
  cloud-masked pixels are excluded before the temporal reduction, so
  low-quality observations do not bias the monthly summary. The `"day"`
  option remains the default, so existing code is unaffected.
   
# land4health 0.2.0 
<hr/>

## 1. Vector-borne disease

- ✔ add `l4h_malaria()`, this function extracts modeled malaria metrics (incidence rate,
    incidence count, parasite rate, mortality rate, mortality count) for *Plasmodium falciparum*
    and *Plasmodium vivax* from the [Malaria Atlas Project](https://malariaatlas.org/) GeoServer
    via WCS 2.0.1. Automatically selects the latest release available.

-  ✔ add `l4h_dengue()` ,downloads dengue case counts from the **OpenDengue Project**, a harmonized, 
   open-access repository of dengue surveillance data from national ministries of health. The function supports national,
   spatial, and temporal extracts filtered by WHO region and country for a specified date range.

## 2. Climate

- ✔ add `l4h_chirps()`, this function extracts precipitation values (daily, monthly, and annual) from [CHIRPS v3](https://www.chc.ucsb.edu/data/chirps3). 
    The user can choose between IMERG-based (`product = "sat"`) or ERA5-based (`product = "rnl"`) daily products.

- ✔ add `l4h_surface_temp()`,extracts daytime or nighttime Land Surface Temperature (LST) for a user-defined region
    and time range using the MODIS MOD11A1.061 product

## 3. Human intervention

- ✔ add `l4h_night_lights()`, extracts global night‑time lights using harmonized DMSP‑OLS and VIIRS data.

- ✔ add `l4h_urban_rural_area()`, calculates the surface area (in km2) of urban, rural, or all settlement classes every 5 years between 
  1985 and 2030 using the GHS-SMOD R2023A dataset.

- ✔ add `l4h_human_built()`, extracts built‑up surface area from GHSL Built‑Up Surface dataset.

## 4. Environment

- ✔ add `l4h_co_column()`, extracts carbon monoxide (CO) concentration from Sentinel-5P TROPOMI.

- ✔ add `l4h_urban_heat_index()`, calculates the Surface Urban Heat Island (SUHI) index using MODIS LST and GHS-SMOD.


## 5. Utils

- ✔ add `l4h_ee_extract()` like an alternative to some problems with[`ee_extract`](https://github.com/r-spatial/rgee/issues/402)

## 6. Others

- New badge to give credit to Innovalab [![](https://raw.githubusercontent.com/harmonize-tools/land4health/ef742944b79b0523b16f3f3fd26e7388ca4e9551/man/figures/innovalab.svg)](https://www.innovalab.info/). 
- Reduction in the number of dependeces
- Improving the progress bar using only the [cli](https://cli.r-lib.org/articles/progress-advanced.html) package.


## 7. Removed

- Removed `l4h_water_proportion()`. The MapBiomas Peru water dataset does not yet have
    a stable API or consistent versioning for reliable programmatic access.


# land4health 0.1.0 
<hr/>

This initial release of **land4health** lays the foundation for the core 
functionality and defines the structure of the main functions, as outlined 
in issue [#3](https://github.com/harmonize-tools/land4health/issues/4).


## ️1. Available Functions

###  Human intervention
- ✔ add `l4h_forest_loss()`

### Accessibility
- ✔ add `l4h_rural_access_index()`
- ✔ add `l4h_travel_time()`

### Environment
- ✔ add `l4h_water_proportion()`

### Climate
- ✔ add `l4h_sebal_modis()`

###  Utils
- ✔ add `l4h_install()`
- ✔ add `l4h_list_metrics()`
- ✔ add `l4h_packages()`

## 2. Features 
- Upgraded assets and databases using **GHA** <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="22" height="22">
  <path fill="#2088ff" d="M26.666 0C11.97 0 0 11.97 0 26.666c0 12.87 9.181 23.651 21.334 26.13v37.87c0 11.77 9.68 21.334 21.332 21.334h.195c1.302 9.023 9.1 16 18.473 16C71.612 128 80 119.612 80 109.334s-8.388-18.668-18.666-18.668c-9.372 0-17.17 6.977-18.473 16h-.195c-8.737 0-16-7.152-16-16V63.779a18.514 18.514 0 0 0 13.24 5.555h2.955c1.303 9.023 9.1 16 18.473 16 9.372 0 17.169-6.977 18.47-16h11.057c1.303 9.023 9.1 16 18.473 16 10.278 0 18.666-8.39 18.666-18.668C128 56.388 119.612 48 109.334 48c-9.373 0-17.171 6.977-18.473 16H79.805c-1.301-9.023-9.098-16-18.471-16s-17.171 6.977-18.473 16h-2.955c-6.433 0-11.793-4.589-12.988-10.672 14.58-.136 26.416-12.05 26.416-26.662C53.334 11.97 41.362 0 26.666 0zm0 5.334A21.292 21.292 0 0 1 48 26.666 21.294 21.294 0 0 1 26.666 48 21.292 21.292 0 0 1 5.334 26.666 21.29 21.29 0 0 1 26.666 5.334zm-5.215 7.541C18.67 12.889 16 15.123 16 18.166v17.043c0 4.043 4.709 6.663 8.145 4.533l13.634-8.455c3.257-2.02 3.274-7.002.032-9.045l-13.635-8.59a5.024 5.024 0 0 0-2.725-.777zm-.117 5.291 13.635 8.588-13.635 8.455V18.166zm40 35.168a13.29 13.29 0 0 1 13.332 13.332A13.293 13.293 0 0 1 61.334 80 13.294 13.294 0 0 1 48 66.666a13.293 13.293 0 0 1 13.334-13.332zm48 0a13.29 13.29 0 0 1 13.332 13.332A13.293 13.293 0 0 1 109.334 80 13.294 13.294 0 0 1 96 66.666a13.293 13.293 0 0 1 13.334-13.332zm-42.568 6.951a2.667 2.667 0 0 0-1.887.78l-6.3 6.294-2.093-2.084a2.667 2.667 0 0 0-3.771.006 2.667 2.667 0 0 0 .008 3.772l3.974 3.96a2.667 2.667 0 0 0 3.766-.001l8.185-8.174a2.667 2.667 0 0 0 .002-3.772 2.667 2.667 0 0 0-1.884-.78zm48 0a2.667 2.667 0 0 0-1.887.78l-6.3 6.294-2.093-2.084a2.667 2.667 0 0 0-3.771.006 2.667 2.667 0 0 0 .008 3.772l3.974 3.96a2.667 2.667 0 0 0 3.766-.001l8.185-8.174a2.667 2.667 0 0 0 .002-3.772 2.667 2.667 0 0 0-1.884-.78zM61.334 96a13.293 13.293 0 0 1 13.332 13.334 13.29 13.29 0 0 1-13.332 13.332A13.293 13.293 0 0 1 48 109.334 13.294 13.294 0 0 1 61.334 96zM56 105.334c-2.193 0-4 1.807-4 4 0 2.195 1.808 4 4 4s4-1.805 4-4c0-2.193-1.807-4-4-4zm10.666 0c-2.193 0-4 1.807-4 4 0 2.195 1.808 4 4 4s4-1.805 4-4c0-2.193-1.807-4-4-4zM56 108c.75 0 1.334.585 1.334 1.334 0 .753-.583 1.332-1.334 1.332-.75 0-1.334-.58-1.334-1.332 0-.75.585-1.334 1.334-1.334zm10.666 0c.75 0 1.334.585 1.334 1.334 0 .753-.583 1.332-1.334 1.332-.75 0-1.332-.58-1.332-1.332 0-.75.583-1.334 1.332-1.334z"/> 
  
  using pipelines with R [#4](https://github.com/harmonize-tools/land4health/issues/4)
- add [lifecycle badges](https://lifecycle.r-lib.org/articles/stages.html) to all exported functions.
  - ![](https://lifecycle.r-lib.org/articles/figures/lifecycle-stable.svg)
  - ![](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)
  - ![](https://lifecycle.r-lib.org/reference/figures/lifecycle-deprecated.svg)
  - ![](https://lifecycle.r-lib.org/reference/figures/lifecycle-superseded.svg)
<br/>
<br/>
- Introduced a new progress bar ( ████████ 100% ) for all functions to enhance the user experience.  [#6](https://github.com/harmonize-tools/land4health/issues/6)

* Initial CRAN submission.
