# Class 17 - Population Scale Analysis HW
Caesar De La Fuente

## Section 4: Visualizing Genetic Differences on a Population Scale

> Q13: Read this file into R and determine the sample size for each
> genotype and their corresponding median expression levels for each of
> these genotypes.

Loading the population data

``` r
Barry_url <- "https://bioboot.github.io/bggn213_F21/class-material/rs8067378_ENSG00000172057.6.txt"
pop_data <- read.table(Barry_url)
head(pop_data)
```

       sample geno      exp
    1 HG00367  A/G 28.96038
    2 NA20768  A/G 20.24449
    3 HG00361  A/A 31.32628
    4 HG00135  A/A 34.11169
    5 NA18870  G/G 18.25141
    6 NA11993  A/A 32.89721

Columns are labeled `sample`, `geno`, and `exp`

Determine Sample Size for each genotype

``` r
library(dplyr)
```

    Attaching package: 'dplyr'

    The following objects are masked from 'package:stats':

        filter, lag

    The following objects are masked from 'package:base':

        intersect, setdiff, setequal, union

``` r
pop_data %>% group_by(geno) %>% summarise(sample_size = n())
```

    # A tibble: 3 × 2
      geno  sample_size
      <chr>       <int>
    1 A/A           108
    2 A/G           233
    3 G/G           121

Determine the Median Expression of each genotype

``` r
pop_data %>% group_by(geno) %>% summarise(sample_size = n(), median = median(exp))
```

    # A tibble: 3 × 3
      geno  sample_size median
      <chr>       <int>  <dbl>
    1 A/A           108   31.2
    2 A/G           233   25.1
    3 G/G           121   20.1

> Q14: Generate a boxplot with a box per genotype, what could you infer
> from the relative expression value between A/A and G/G displayed in
> this plot? Does the SNP effect the expression of ORMDL3?

``` r
library(ggplot2)

grouped_data <- pop_data %>% group_by(geno)
head(grouped_data)
```

    # A tibble: 6 × 3
    # Groups:   geno [3]
      sample  geno    exp
      <chr>   <chr> <dbl>
    1 HG00367 A/G    29.0
    2 NA20768 A/G    20.2
    3 HG00361 A/A    31.3
    4 HG00135 A/A    34.1
    5 NA18870 G/G    18.3
    6 NA11993 A/A    32.9

``` r
ggplot(grouped_data, aes(geno, exp, fill = geno)) +
   geom_jitter(alpha = 0.33)+
  geom_boxplot()+
  labs(x = "Genotype", y = "Expression")
```

![](Class17_HW_files/figure-commonmark/unnamed-chunk-4-1.png)

From the boxplot, you could infer that the A/A genotype is associated
with higher ORMDL3 expression, while the G/G genotype is associated with
lower expression
