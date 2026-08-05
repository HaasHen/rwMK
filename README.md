rwMK
================

<!-- README.md is generated from README.Rmd. Please edit that file -->

# rwMK

The **rwMK** package implements the **Rolling Window Mann-Kendall
(RW-MK)** framework for detecting evolving trends (“trends within
trends”) in hydrological and environmental time series.

Unlike traditional Mann-Kendall analyses that estimate a single trend
over an entire record, RW-MK applies the Mann-Kendall test and Sen’s
slope estimator to a sequence of overlapping windows. This approach
provides a continuous assessment of trend direction, magnitude, and
significance through time, allowing users to identify emerging trends,
trend reversals, and multi-decadal variability.

## Features

- Rolling Mann-Kendall trend analysis
- Rolling Sen’s slope estimation
- User-defined window lengths
- User-defined overlap intervals
- Whole-period trend analysis
- Publication-ready visualizations
- Built-in example dataset

## Installation

Install the development version from GitHub:

``` r
install.packages("remotes")

remotes::install_github("HaasHen/rwMK")
```

## Example Dataset

The package includes an annual streamflow dataset:

``` r
data(claiborne_flow)

head(claiborne_flow)
#>   Year      Flow
#> 1 1980 1162.6360
#> 2 1981  515.3386
#> 3 1982 1046.9737
#> 4 1983 1347.8347
#> 5 1984 1036.9225
#> 6 1985  577.5045
```

## Rolling Window Mann-Kendall Analysis

``` r
results <- rw_mk(
  data = claiborne_flow,
  year_col = "Year",
  value_col = "Flow",
  window = 20,
  step = 1
)

head(results)
#>   start_year end_year     years       mk_z   p_value  sen_slope    trend
#> 1       1980     1999 1980-1999  0.0000000 1.0000000  -0.716218 No trend
#> 2       1981     2000 1981-2000 -0.1622214 0.8711315  -3.557736 No trend
#> 3       1982     2001 1982-2001 -0.7462185 0.4555354  -8.294336 No trend
#> 4       1983     2002 1983-2002 -0.6813300 0.4956627 -10.441110 No trend
#> 5       1984     2003 1984-2003  0.4866643 0.6264963   6.591539 No trend
#> 6       1985     2004 1985-2004  0.6164414 0.5376032   9.585361 No trend
```

## Whole-Period Trend

``` r
whole <- whole_mk(
  data = claiborne_flow,
  value_col = "Flow"
)

whole
#>        mk_z  p_value sen_slope mean_value
#> 1 -1.336601 0.181353 -4.979079   834.1164
```

## Plot Rolling Mann-Kendall Results

``` r
plot_rw_mk(results)
```

<img src="man/figures/README-unnamed-chunk-5-1.png" width="100%" />

## Plot Rolling Sen’s Slope

``` r
plot_rw_sen(results)
```

<img src="man/figures/README-unnamed-chunk-6-1.png" width="100%" />

## Dual-Axis Visualization

``` r
plot_rw_dual(
  results,
  whole_z = whole$mk_z
)
```

<img src="man/figures/README-unnamed-chunk-7-1.png" width="100%" />

## Using Your Own Data

Users can apply RW-MK to any time series stored in a CSV file. The dataset must contain:

- A year column
- A numeric variable column

Example CSV format:

| Year | Flow |
|------|------|
| 1980 | 1162.64 |
| 1981 | 515.34 |
| 1982 | 1046.97 |

Read the data:

```r
my_data <- read.csv("my_streamflow.csv")

head(my_data)
```

Apply RW-MK:

```r
results <- rw_mk(
  data = my_data,
  year_col = "Year",
  value_col = "Flow",
  window = 30,
  step = 1
)
```

Visualize results:

```r
plot_rw_mk(results)
```

### Data with dates

If your dataset contains dates rather than years:

```r
my_data <- read.csv("my_streamflow.csv")

my_data$Date <- as.Date(my_data$Date)

my_data$Year <- as.numeric(format(my_data$Date,"%Y"))

results <- rw_mk(
  data = my_data,
  year_col = "Year",
  value_col = "Flow"
)
```
## Scientific Background

The Rolling Window Mann-Kendall (RW-MK) framework was developed to
identify evolving hydrological trends that may not be detectable using
conventional trend analyses applied to an entire record. By repeatedly
applying the Mann-Kendall test and Sen’s slope estimator to overlapping
windows, RW-MK enables the detection of trend emergence, weakening,
strengthening, and reversal.

The method is particularly useful for evaluating hydrological responses
to climate variability, climate change, land-use change, water
management interventions, and other non-stationary drivers.

## How RW-MK Relates to Existing Trend Methods

The RW-MK framework builds on the broader family of moving-window and
sub-period trend methods, but it is designed for a specific purpose:
detecting evolving hydrological trends across overlapping windows.

### Traditional Mann-Kendall Test

The traditional Mann-Kendall test evaluates one monotonic trend over the
full record. It is useful for detecting long-term trends but can miss
shorter sub-periods of significant increase, decrease, weakening, or
reversal.

### Seasonal Kendall and `seaRoll`

Seasonal Kendall methods are well suited for seasonally structured data,
especially water-quality variables. Existing tools such as the `seaRoll`
function in the R package `wql` apply the Seasonal Kendall test over
rolling windows. RW-MK complements these tools by applying the
Mann-Kendall test and Sen’s slope to continuous hydrological metrics
that are not necessarily organized by season, such as annual flows, IHA
indicators, percentile flows, and other ecohydrological time series.

### Güçlü (2018) Partial MK Segmentation

Güçlü (2018) applied partial Mann-Kendall tests to fixed sub-periods to
evaluate trend stability. RW-MK is conceptually related to this idea but
differs by using overlapping windows shifted through time, producing a
continuous chronology of trend direction, magnitude, and significance.

### Şen (2024) Moving Trend Method

Şen (2024) developed a moving trend method based on the Innovative Trend
Analysis framework. This approach is useful for identifying nonlinear
and dynamic behavior in hydro-meteorological series. RW-MK complements
this by retaining the non-parametric MK/Sen statistical framework and
providing window-specific p-values and Sen slope estimates.

### Summary

RW-MK is not intended to replace existing methods. Instead, it provides
a complementary MK-centered framework for identifying “trends within
trends” in hydrological and ecohydrological time series.

## Citation

If you use **rwMK** in research or publications, please cite:

Haas, H., Esit, M., Kalin, L., Lehrter, J., 2026. *Ecohydrological trend
detection in the Mobile Bay Watershed-AL using a rolling window
Mann-Kendall test*. **Journal of Hydrology**, 678, 136056.
<https://doi.org/10.1016/j.jhydrol.2026.136056>

## License

MIT License.
