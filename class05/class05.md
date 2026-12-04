# Class 05: Data Viz with ggplot
Caesar De La Fuente (200203606)

- [Background](#background)
  - [Comparing base graphics with
    ggplot](#comparing-base-graphics-with-ggplot)
- [The GapMinder data](#the-gapminder-data)

## Background

Today we are going to learn all about the **ggplot2** package in R.

There are tonnes of graphics in R. These include “base R graphics” (like
the `plot()` function we used last day) and add on packages like
**ggplot2**.

### Comparing base graphics with ggplot

We can use the in-built data frame `cars` to play with plotting:

``` r
head(cars)
```

      speed dist
    1     4    2
    2     4   10
    3     7    4
    4     7   22
    5     8   16
    6     9   10

``` r
plot(cars)
```

![](class05_files/figure-commonmark/unnamed-chunk-2-1.png)

Now with ggplot:

> I do not want to run \`install.packages(“ggplot2”) in my quarto
> document.

``` r
library(ggplot2)
ggplot(cars)
```

![](class05_files/figure-commonmark/unnamed-chunk-3-1.png)

Did not work.

Every ggplot needs at least 3 things (called layers) to work:

- the **data** (data.frame we want to plot from)
- the **aesthetics**, or **aes** (how the columns of the data map to the
  plot)
- the **geometry**, or **geom** (how you want the plot drawn, points,
  lines, etc.)

``` r
ggplot(data = cars) + 
  aes(x = speed, y = dist) +
  geom_point() +
  geom_smooth(method = lm, color = "red", se = F) +
  theme_classic() + 
  labs(x = "Speed (MPH)",
       y = "Stopping Distance (ft)",
       title = "Silly Plot of Stopping Distances")
```

    `geom_smooth()` using formula = 'y ~ x'

![](class05_files/figure-commonmark/unnamed-chunk-4-1.png)

We have to do a bit more work to start the plot, but we have
exponentially more customization.

``` r
url <- "https://bioboot.github.io/bimm143_S20/class-material/up_down_expression.txt"
genes <- read.delim(url)
head(genes)
```

            Gene Condition1 Condition2      State
    1      A4GNT -3.6808610 -3.4401355 unchanging
    2       AAAS  4.5479580  4.3864126 unchanging
    3      AASDH  3.7190695  3.4787276 unchanging
    4       AATF  5.0784720  5.0151916 unchanging
    5       AATK  0.4711421  0.5598642 unchanging
    6 AB015752.4 -3.6808610 -3.5921390 unchanging

``` r
myplot <- ggplot(genes) +
       aes(x = Condition1, y = Condition2, col = State) +
       geom_point() +
       scale_color_manual(values = c("red", "grey", "blue")) + 
       labs(x = "Control (No Drug)",
            y = "Drug Treatment",
            title = "Gene expression changes upon drug treatment",
            subtitle = "GLP-1 inhibitor from Novo")

myplot
```

![](class05_files/figure-commonmark/unnamed-chunk-5-1.png)

``` r
myplot + theme_bw()
```

![](class05_files/figure-commonmark/unnamed-chunk-6-1.png)

> Q. How many genes are in this dataset?

``` r
nrow(genes)
```

    [1] 5196

> Q. How many are “up” regulated?

``` r
table(genes$State)
```

          down unchanging         up 
            72       4997        127 

``` r
#or

sum(genes$State == "up")
```

    [1] 127

> Q. What percent of genes are “down” regulated?

``` r
down_gene_fraction <- round((sum(genes$State == "down")/nrow(genes)*100), digits = 2)

down_gene_fraction
```

    [1] 1.39

> Q. What percent of genes are “up” regulated?

``` r
up_gene_fraction <- round((sum(genes$State == "up")/nrow(genes)*100), digits = 2)

up_gene_fraction
```

    [1] 2.44

We can install extra packages with `install.packages()` like themed ones
for Spongebob or Star Wars and use **patchwork** to combine plots

``` r
library(patchwork)

# Setup some example plots 
p1 <- ggplot(mtcars) + geom_point(aes(mpg, disp))
p2 <- ggplot(mtcars) + geom_boxplot(aes(gear, disp, group = gear))
p3 <- ggplot(mtcars) + geom_smooth(aes(disp, qsec))
p4 <- ggplot(mtcars) + geom_bar(aes(carb))

# Use patchwork to combine them here:
(p1 | p2 | p3) / p4
```

    `geom_smooth()` using method = 'loess' and formula = 'y ~ x'

![](class05_files/figure-commonmark/unnamed-chunk-11-1.png)

``` r
myplot + 
  facet_wrap(~State)
```

![](class05_files/figure-commonmark/unnamed-chunk-12-1.png)

## The GapMinder data

The gapminder dataset is rather famous socioeconomic dataset that has
lots of stuff we can plot (try not to be sad thinking about the
realities).

``` r
# File location online
library(gapminder)

url <- "https://raw.githubusercontent.com/jennybc/gapminder/master/inst/extdata/gapminder.tsv"

gapminder <- read.delim(url)
```

> Q. How many data entries are there in this dataset?

``` r
nrow(gapminder)
```

    [1] 1704

> Q. How many countries are in this dataset?

*Ojo*, have a look!

``` r
head(gapminder)
```

          country continent year lifeExp      pop gdpPercap
    1 Afghanistan      Asia 1952  28.801  8425333  779.4453
    2 Afghanistan      Asia 1957  30.332  9240934  820.8530
    3 Afghanistan      Asia 1962  31.997 10267083  853.1007
    4 Afghanistan      Asia 1967  34.020 11537966  836.1971
    5 Afghanistan      Asia 1972  36.088 13079460  739.9811
    6 Afghanistan      Asia 1977  38.438 14880372  786.1134

Not that helpful when its alphabetical…

Let’s use the `unique()` function to get how many unique countries there
are.

``` r
unique(gapminder$country)
```

      [1] "Afghanistan"              "Albania"                 
      [3] "Algeria"                  "Angola"                  
      [5] "Argentina"                "Australia"               
      [7] "Austria"                  "Bahrain"                 
      [9] "Bangladesh"               "Belgium"                 
     [11] "Benin"                    "Bolivia"                 
     [13] "Bosnia and Herzegovina"   "Botswana"                
     [15] "Brazil"                   "Bulgaria"                
     [17] "Burkina Faso"             "Burundi"                 
     [19] "Cambodia"                 "Cameroon"                
     [21] "Canada"                   "Central African Republic"
     [23] "Chad"                     "Chile"                   
     [25] "China"                    "Colombia"                
     [27] "Comoros"                  "Congo, Dem. Rep."        
     [29] "Congo, Rep."              "Costa Rica"              
     [31] "Cote d'Ivoire"            "Croatia"                 
     [33] "Cuba"                     "Czech Republic"          
     [35] "Denmark"                  "Djibouti"                
     [37] "Dominican Republic"       "Ecuador"                 
     [39] "Egypt"                    "El Salvador"             
     [41] "Equatorial Guinea"        "Eritrea"                 
     [43] "Ethiopia"                 "Finland"                 
     [45] "France"                   "Gabon"                   
     [47] "Gambia"                   "Germany"                 
     [49] "Ghana"                    "Greece"                  
     [51] "Guatemala"                "Guinea"                  
     [53] "Guinea-Bissau"            "Haiti"                   
     [55] "Honduras"                 "Hong Kong, China"        
     [57] "Hungary"                  "Iceland"                 
     [59] "India"                    "Indonesia"               
     [61] "Iran"                     "Iraq"                    
     [63] "Ireland"                  "Israel"                  
     [65] "Italy"                    "Jamaica"                 
     [67] "Japan"                    "Jordan"                  
     [69] "Kenya"                    "Korea, Dem. Rep."        
     [71] "Korea, Rep."              "Kuwait"                  
     [73] "Lebanon"                  "Lesotho"                 
     [75] "Liberia"                  "Libya"                   
     [77] "Madagascar"               "Malawi"                  
     [79] "Malaysia"                 "Mali"                    
     [81] "Mauritania"               "Mauritius"               
     [83] "Mexico"                   "Mongolia"                
     [85] "Montenegro"               "Morocco"                 
     [87] "Mozambique"               "Myanmar"                 
     [89] "Namibia"                  "Nepal"                   
     [91] "Netherlands"              "New Zealand"             
     [93] "Nicaragua"                "Niger"                   
     [95] "Nigeria"                  "Norway"                  
     [97] "Oman"                     "Pakistan"                
     [99] "Panama"                   "Paraguay"                
    [101] "Peru"                     "Philippines"             
    [103] "Poland"                   "Portugal"                
    [105] "Puerto Rico"              "Reunion"                 
    [107] "Romania"                  "Rwanda"                  
    [109] "Sao Tome and Principe"    "Saudi Arabia"            
    [111] "Senegal"                  "Serbia"                  
    [113] "Sierra Leone"             "Singapore"               
    [115] "Slovak Republic"          "Slovenia"                
    [117] "Somalia"                  "South Africa"            
    [119] "Spain"                    "Sri Lanka"               
    [121] "Sudan"                    "Swaziland"               
    [123] "Sweden"                   "Switzerland"             
    [125] "Syria"                    "Taiwan"                  
    [127] "Tanzania"                 "Thailand"                
    [129] "Togo"                     "Trinidad and Tobago"     
    [131] "Tunisia"                  "Turkey"                  
    [133] "Uganda"                   "United Kingdom"          
    [135] "United States"            "Uruguay"                 
    [137] "Venezuela"                "Vietnam"                 
    [139] "West Bank and Gaza"       "Yemen, Rep."             
    [141] "Zambia"                   "Zimbabwe"                

``` r
length(unique(gapminder$country))
```

    [1] 142

Let’s try to plot it now! Hopefully it won’t end up depressing!

``` r
sadplot <- ggplot(gapminder) +
       aes(x = gdpPercap, y = lifeExp) +
       geom_point(alpha = 0.3) +
       labs(x = "GDP Per Capita",
            y = "Life Expectancy",
            title = "Saddest plot",
            subtitle = "for real")

sadplot
```

![](class05_files/figure-commonmark/unnamed-chunk-17-1.png)

Let’s add some color… yay…

``` r
sadplot + aes(col = continent)
```

![](class05_files/figure-commonmark/unnamed-chunk-18-1.png)

Let’s split the continents by faceting

``` r
sadplot + 
  aes(col = continent) +
  facet_wrap(~continent)
```

![](class05_files/figure-commonmark/unnamed-chunk-19-1.png)

Let’s try Histograms and Boxplots

``` r
ggplot(gapminder) +
  aes(lifeExp, fill = continent) + 
  geom_histogram()
```

    `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](class05_files/figure-commonmark/unnamed-chunk-20-1.png)

``` r
sadBoxplot <- ggplot(gapminder) + 
  aes(x = lifeExp, continent, fill = continent) + 
  geom_boxplot()

sadBoxplot
```

![](class05_files/figure-commonmark/unnamed-chunk-21-1.png)
