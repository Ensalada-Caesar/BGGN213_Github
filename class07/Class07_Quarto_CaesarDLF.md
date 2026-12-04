# Class 7: Machine Learning Part 1
Caesar De La Fuente

## Background

Today we will explore some unsupervised machine learning methods that
are very popular in bioinformatics, including clustering and
dimensionality reduction methods (PCA)

## K-means clustering

We need to be careful when using k-means because it can easily be abused
to highlight relationships that aren’t real via forced clustering.

The main function in “base R” for K-means is called `kmeans()`.

Before going too deep, let’s make up some data to cluster where we know
what the answer SHOULD be. For this, we can use `rnorm()` function,
similar to sample, it will generate random numbers sampled from a normal
distribution.

``` r
#Use rnorm() to sample 10 numbers from a normal distribution.
rnorm(10)
```

     [1] -0.4176123  0.9531708  0.5379097 -1.2107907 -0.3488110  0.2702649
     [7]  1.0182493  0.8333155  1.6411144  0.4719727

``` r
#We can increase the sample size and visualize the distribution
hist(rnorm(10000))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-1-1.png)

> Q. Return 30 numbers centered at +3 using rnorm() (normal
> distribution), and another centered at -3

``` r
rnorm(n = 30, mean = 3)
```

     [1] 1.939391 3.892543 2.067443 4.489731 3.266471 2.536684 3.246306 1.870070
     [9] 2.305034 2.755655 1.669863 3.951804 1.929089 4.010388 1.164106 1.641555
    [17] 2.469064 3.638639 3.113333 2.532949 3.050694 2.689562 2.758608 2.153138
    [25] 3.944012 1.787370 1.393304 2.023789 1.922503 3.382017

``` r
#The n = # can also just be the desired n number itself
rnorm(30, mean = 3)
```

     [1] 2.327333 3.843006 2.214206 3.144964 3.643786 4.483439 2.930598 3.843618
     [9] 5.250017 1.590830 2.978811 3.287672 3.311521 4.556526 3.055465 2.595058
    [17] 4.919019 3.342826 3.360919 2.483025 3.484513 4.706343 2.465317 1.688004
    [25] 3.129740 2.866874 2.443384 3.297406 3.192087 1.979085

``` r
#Make the second rnorm() and concatenate
x <- c( rnorm(30, mean = 3),
        rnorm(30, mean = -3))

x
```

     [1]  3.796639  1.957671  3.268580  3.926658  2.208028  1.723402  3.476716
     [8]  1.845511  2.538764  2.420940  1.829140  4.034065  3.377254  3.655092
    [15]  2.850822  2.389251  1.049162  3.512124  0.992929  3.197686  2.916350
    [22]  2.162894  2.594635  3.713782  2.220440  4.581162  2.963493  4.420597
    [29]  3.666606  2.859563 -1.743080 -3.179597 -1.180129 -2.544696 -2.191948
    [36] -5.054843 -3.332564 -4.677409 -3.097388 -2.210942 -2.862334 -2.719993
    [43] -3.517432 -2.692917 -2.707711 -3.256241 -2.776966 -2.982009 -3.814937
    [50] -3.536002 -3.412338 -2.182208 -3.527250 -2.884814 -3.080125 -4.315165
    [57] -1.520781 -1.837184 -5.662764 -4.207832

``` r
#Reverse an order with rev()
rev( letters )
```

     [1] "z" "y" "x" "w" "v" "u" "t" "s" "r" "q" "p" "o" "n" "m" "l" "k" "j" "i" "h"
    [20] "g" "f" "e" "d" "c" "b" "a"

``` r
rev(x)
```

     [1] -4.207832 -5.662764 -1.837184 -1.520781 -4.315165 -3.080125 -2.884814
     [8] -3.527250 -2.182208 -3.412338 -3.536002 -3.814937 -2.982009 -2.776966
    [15] -3.256241 -2.707711 -2.692917 -3.517432 -2.719993 -2.862334 -2.210942
    [22] -3.097388 -4.677409 -3.332564 -5.054843 -2.191948 -2.544696 -1.180129
    [29] -3.179597 -1.743080  2.859563  3.666606  4.420597  2.963493  4.581162
    [36]  2.220440  3.713782  2.594635  2.162894  2.916350  3.197686  0.992929
    [43]  3.512124  1.049162  2.389251  2.850822  3.655092  3.377254  4.034065
    [50]  1.829140  2.420940  2.538764  1.845511  3.476716  1.723402  2.208028
    [57]  3.926658  3.268580  1.957671  3.796639

``` r
#Combine vectors into columns
z <- cbind(x = x, y = rev(x))
z
```

                  x         y
     [1,]  3.796639 -4.207832
     [2,]  1.957671 -5.662764
     [3,]  3.268580 -1.837184
     [4,]  3.926658 -1.520781
     [5,]  2.208028 -4.315165
     [6,]  1.723402 -3.080125
     [7,]  3.476716 -2.884814
     [8,]  1.845511 -3.527250
     [9,]  2.538764 -2.182208
    [10,]  2.420940 -3.412338
    [11,]  1.829140 -3.536002
    [12,]  4.034065 -3.814937
    [13,]  3.377254 -2.982009
    [14,]  3.655092 -2.776966
    [15,]  2.850822 -3.256241
    [16,]  2.389251 -2.707711
    [17,]  1.049162 -2.692917
    [18,]  3.512124 -3.517432
    [19,]  0.992929 -2.719993
    [20,]  3.197686 -2.862334
    [21,]  2.916350 -2.210942
    [22,]  2.162894 -3.097388
    [23,]  2.594635 -4.677409
    [24,]  3.713782 -3.332564
    [25,]  2.220440 -5.054843
    [26,]  4.581162 -2.191948
    [27,]  2.963493 -2.544696
    [28,]  4.420597 -1.180129
    [29,]  3.666606 -3.179597
    [30,]  2.859563 -1.743080
    [31,] -1.743080  2.859563
    [32,] -3.179597  3.666606
    [33,] -1.180129  4.420597
    [34,] -2.544696  2.963493
    [35,] -2.191948  4.581162
    [36,] -5.054843  2.220440
    [37,] -3.332564  3.713782
    [38,] -4.677409  2.594635
    [39,] -3.097388  2.162894
    [40,] -2.210942  2.916350
    [41,] -2.862334  3.197686
    [42,] -2.719993  0.992929
    [43,] -3.517432  3.512124
    [44,] -2.692917  1.049162
    [45,] -2.707711  2.389251
    [46,] -3.256241  2.850822
    [47,] -2.776966  3.655092
    [48,] -2.982009  3.377254
    [49,] -3.814937  4.034065
    [50,] -3.536002  1.829140
    [51,] -3.412338  2.420940
    [52,] -2.182208  2.538764
    [53,] -3.527250  1.845511
    [54,] -2.884814  3.476716
    [55,] -3.080125  1.723402
    [56,] -4.315165  2.208028
    [57,] -1.520781  3.926658
    [58,] -1.837184  3.268580
    [59,] -5.662764  1.957671
    [60,] -4.207832  3.796639

``` r
#Combine vectors into rows
z_row <- rbind(x = x, y = rev(x))
z_row
```

           [,1]      [,2]      [,3]      [,4]      [,5]      [,6]      [,7]
    x  3.796639  1.957671  3.268580  3.926658  2.208028  1.723402  3.476716
    y -4.207832 -5.662764 -1.837184 -1.520781 -4.315165 -3.080125 -2.884814
           [,8]      [,9]     [,10]     [,11]     [,12]     [,13]     [,14]
    x  1.845511  2.538764  2.420940  1.829140  4.034065  3.377254  3.655092
    y -3.527250 -2.182208 -3.412338 -3.536002 -3.814937 -2.982009 -2.776966
          [,15]     [,16]     [,17]     [,18]     [,19]     [,20]     [,21]
    x  2.850822  2.389251  1.049162  3.512124  0.992929  3.197686  2.916350
    y -3.256241 -2.707711 -2.692917 -3.517432 -2.719993 -2.862334 -2.210942
          [,22]     [,23]     [,24]     [,25]     [,26]     [,27]     [,28]
    x  2.162894  2.594635  3.713782  2.220440  4.581162  2.963493  4.420597
    y -3.097388 -4.677409 -3.332564 -5.054843 -2.191948 -2.544696 -1.180129
          [,29]     [,30]     [,31]     [,32]     [,33]     [,34]     [,35]
    x  3.666606  2.859563 -1.743080 -3.179597 -1.180129 -2.544696 -2.191948
    y -3.179597 -1.743080  2.859563  3.666606  4.420597  2.963493  4.581162
          [,36]     [,37]     [,38]     [,39]     [,40]     [,41]     [,42]
    x -5.054843 -3.332564 -4.677409 -3.097388 -2.210942 -2.862334 -2.719993
    y  2.220440  3.713782  2.594635  2.162894  2.916350  3.197686  0.992929
          [,43]     [,44]     [,45]     [,46]     [,47]     [,48]     [,49]
    x -3.517432 -2.692917 -2.707711 -3.256241 -2.776966 -2.982009 -3.814937
    y  3.512124  1.049162  2.389251  2.850822  3.655092  3.377254  4.034065
          [,50]     [,51]     [,52]     [,53]     [,54]     [,55]     [,56]
    x -3.536002 -3.412338 -2.182208 -3.527250 -2.884814 -3.080125 -4.315165
    y  1.829140  2.420940  2.538764  1.845511  3.476716  1.723402  2.208028
          [,57]     [,58]     [,59]     [,60]
    x -1.520781 -1.837184 -5.662764 -4.207832
    y  3.926658  3.268580  1.957671  3.796639

``` r
plot(z)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-3-1.png)

Now let’s try using our z data into clusters via `kmeans()`

``` r
k <- kmeans(z, centers = 2)

k
```

    K-means clustering with 2 clusters of sizes 30, 30

    Cluster means:
              x         y
    1 -3.090320  2.871665
    2  2.871665 -3.090320

    Clustering vector:
     [1] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 1 1 1 1 1 1 1
    [39] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

    Within cluster sum of squares by cluster:
    [1] 54.92398 54.92398
     (between_SS / total_SS =  90.7 %)

    Available components:

    [1] "cluster"      "centers"      "totss"        "withinss"     "tot.withinss"
    [6] "betweenss"    "size"         "iter"         "ifault"      

> Q. How do you get at the main clustering result (i.e. the “clustering
> vector” a.k.a. “membership vector” or “cluster”)?

``` r
k$cluster
```

     [1] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 1 1 1 1 1 1 1
    [39] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

``` r
k$size
```

    [1] 30 30

> Q. Make a results figure showing our data colored by cluster
> membership (and bonus points if you add the cluster centers)

``` r
library(ggplot2)

z
```

                  x         y
     [1,]  3.796639 -4.207832
     [2,]  1.957671 -5.662764
     [3,]  3.268580 -1.837184
     [4,]  3.926658 -1.520781
     [5,]  2.208028 -4.315165
     [6,]  1.723402 -3.080125
     [7,]  3.476716 -2.884814
     [8,]  1.845511 -3.527250
     [9,]  2.538764 -2.182208
    [10,]  2.420940 -3.412338
    [11,]  1.829140 -3.536002
    [12,]  4.034065 -3.814937
    [13,]  3.377254 -2.982009
    [14,]  3.655092 -2.776966
    [15,]  2.850822 -3.256241
    [16,]  2.389251 -2.707711
    [17,]  1.049162 -2.692917
    [18,]  3.512124 -3.517432
    [19,]  0.992929 -2.719993
    [20,]  3.197686 -2.862334
    [21,]  2.916350 -2.210942
    [22,]  2.162894 -3.097388
    [23,]  2.594635 -4.677409
    [24,]  3.713782 -3.332564
    [25,]  2.220440 -5.054843
    [26,]  4.581162 -2.191948
    [27,]  2.963493 -2.544696
    [28,]  4.420597 -1.180129
    [29,]  3.666606 -3.179597
    [30,]  2.859563 -1.743080
    [31,] -1.743080  2.859563
    [32,] -3.179597  3.666606
    [33,] -1.180129  4.420597
    [34,] -2.544696  2.963493
    [35,] -2.191948  4.581162
    [36,] -5.054843  2.220440
    [37,] -3.332564  3.713782
    [38,] -4.677409  2.594635
    [39,] -3.097388  2.162894
    [40,] -2.210942  2.916350
    [41,] -2.862334  3.197686
    [42,] -2.719993  0.992929
    [43,] -3.517432  3.512124
    [44,] -2.692917  1.049162
    [45,] -2.707711  2.389251
    [46,] -3.256241  2.850822
    [47,] -2.776966  3.655092
    [48,] -2.982009  3.377254
    [49,] -3.814937  4.034065
    [50,] -3.536002  1.829140
    [51,] -3.412338  2.420940
    [52,] -2.182208  2.538764
    [53,] -3.527250  1.845511
    [54,] -2.884814  3.476716
    [55,] -3.080125  1.723402
    [56,] -4.315165  2.208028
    [57,] -1.520781  3.926658
    [58,] -1.837184  3.268580
    [59,] -5.662764  1.957671
    [60,] -4.207832  3.796639

``` r
plot(z, col = c("black", "red"))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-6-1.png)

``` r
plot(z, col = c(1,2))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-6-2.png)

``` r
k$centers
```

              x         y
    1 -3.090320  2.871665
    2  2.871665 -3.090320

``` r
plot(z, col = k$cluster) +
points(k$centers, col = "blue", pch = 15, cex =2)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-6-3.png)

    integer(0)

> Q. Run K-means again and cluster into 4 groups and show the results
> figure as above

``` r
k4 <- kmeans(z, centers = 4)

k4
```

    K-means clustering with 4 clusters of sizes 30, 14, 5, 11

    Cluster means:
              x         y
    1  2.871665 -3.090320
    2 -3.032877  3.292046
    3 -1.694624  3.811312
    4 -3.797836  1.909523

    Clustering vector:
     [1] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 2 3 2 3 4 2 4
    [39] 4 2 2 4 2 4 2 2 2 2 2 4 4 2 4 2 4 4 3 3 4 2

    Within cluster sum of squares by cluster:
    [1] 54.923983  7.430630  2.742515 12.386792
     (between_SS / total_SS =  93.4 %)

    Available components:

    [1] "cluster"      "centers"      "totss"        "withinss"     "tot.withinss"
    [6] "betweenss"    "size"         "iter"         "ifault"      

``` r
plot(z, col = k4$cluster) +
points(k4$centers, col = "blue", pch = 15, cex =2)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-7-1.png)

    integer(0)

> Q. Run kmeans with different values of `centers` between 1 and 10

``` r
for(i in 1:10) {
  cat(i)
}
```

    12345678910

``` r
for(i in 1:10) {
  cat(i, "\n")
}
```

    1 
    2 
    3 
    4 
    5 
    6 
    7 
    8 
    9 
    10 

``` r
ans <- NULL

for(i in 1:10) {
    cat(i, "\n")
    kmeans(z, centers = i)
    ans <- c(ans, i)
}
```

    1 
    2 
    3 
    4 
    5 
    6 
    7 
    8 
    9 
    10 

``` r
ans
```

     [1]  1  2  3  4  5  6  7  8  9 10

``` r
ans <- NULL

for(i in 1:10) {
    cat(i, "\n")
    k10 <- kmeans(z, centers = i)
    ans <- c(ans, k10$tot.withinss)
}
```

    1 
    2 
    3 
    4 
    5 
    6 
    7 
    8 
    9 
    10 

``` r
ans
```

     [1] 1176.20598  109.84797   85.07545   60.30294   50.76283   42.79855
     [7]   37.85622   25.29416   21.16160   17.65597

Here’s an “elbow plot” as we are looking for the elbow that has optimal
clustering for our data.

``` r
plot(ans, typ = "o")
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-11-1.png)

## Hierarchical Clustering

The main function for Hierarchical Clustering in base R is called
`hclust()`. This function does not take our “raw” data for clustering,
rather you must provide the function with a “distance matrix” computed
from your data.

``` r
d <- dist(z)
?hclust()
```

    starting httpd help server ... done

``` r
hc <- hclust(d)
hc
```

    Call:
    hclust(d = d)

    Cluster method   : complete 
    Distance         : euclidean 
    Number of objects: 60 

``` r
plot(hc) +
abline(h = 8, col = "red")
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-13-1.png)

    integer(0)

We can “cut” our tree at a given heigh to yield groupings
(i.e. clusters). In R we do this with the `cutree()` function.

``` r
cutree(hc, h = 8)
```

     [1] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2
    [39] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2

We can also run `cutree()` with `k=2` instead of a given `h=` height
values

``` r
grps <- cutree(hc, k=2)
grps
```

     [1] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2
    [39] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2

> Q. Make a results figure of our data `z` colored by our Hierarchical
> clustering results:

``` r
plot(z, col = grps)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-16-1.png)

## Principal Component Analysis (PCA)

Here we play with some silly data on the unhealthy eating habits of
folks from the UK.

``` r
url <- "https://tinyurl.com/UK-foods"
x <- read.csv(url)

#How many rows and columns in the new data frame?
nrow(x)
```

    [1] 17

``` r
ncol(x)
```

    [1] 5

``` r
#dim() gives rows then columns
dim(x)
```

    [1] 17  5

Improper reading of column names

``` r
rownames(x) <- x[,1]
x <- x[,1]
x
```

     [1] "Cheese"              "Carcass_meat "       "Other_meat "        
     [4] "Fish"                "Fats_and_oils "      "Sugars"             
     [7] "Fresh_potatoes "     "Fresh_Veg "          "Other_Veg "         
    [10] "Processed_potatoes " "Processed_Veg "      "Fresh_fruit "       
    [13] "Cereals "            "Beverages"           "Soft_drinks "       
    [16] "Alcoholic_drinks "   "Confectionery "     

Make the data frame read the first column as the row names

``` r
url <- "https://tinyurl.com/UK-foods"
x <- read.csv(url, row.names = 1)
x
```

                        England Wales Scotland N.Ireland
    Cheese                  105   103      103        66
    Carcass_meat            245   227      242       267
    Other_meat              685   803      750       586
    Fish                    147   160      122        93
    Fats_and_oils           193   235      184       209
    Sugars                  156   175      147       139
    Fresh_potatoes          720   874      566      1033
    Fresh_Veg               253   265      171       143
    Other_Veg               488   570      418       355
    Processed_potatoes      198   203      220       187
    Processed_Veg           360   365      337       334
    Fresh_fruit            1102  1137      957       674
    Cereals                1472  1582     1462      1494
    Beverages                57    73       53        47
    Soft_drinks            1374  1256     1572      1506
    Alcoholic_drinks        375   475      458       135
    Confectionery            54    64       62        41

``` r
View(x)

#Now we have 17 rows and 4 columns
dim(x)
```

    [1] 17  4

First attempt at visualizing trends

``` r
#Kind of a bad plot
barplot(as.matrix(x), beside=T, col=rainbow(nrow(x)))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-20-1.png)

``` r
#But we can make it worse
barplot(as.matrix(x), beside=F, col=rainbow(nrow(x)))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-20-2.png)

A somewhat useful pairs plot to compare countries pairwise

``` r
pairs(x, col=rainbow(nrow(x)), pch=16)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-21-1.png)

Now let’s make a pretty heatmap

``` r
library(pheatmap)

pheatmap( as.matrix(x) )
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-22-1.png)

## PCA to the rescue

We have too many dimensions and its hard to find general relationships,
even for smaller data sets.

The main function in base R for PCA is `prcomp()`.

For this function we wil want to take the transpose of our data so we
analyze the foods.

``` r
x
```

                        England Wales Scotland N.Ireland
    Cheese                  105   103      103        66
    Carcass_meat            245   227      242       267
    Other_meat              685   803      750       586
    Fish                    147   160      122        93
    Fats_and_oils           193   235      184       209
    Sugars                  156   175      147       139
    Fresh_potatoes          720   874      566      1033
    Fresh_Veg               253   265      171       143
    Other_Veg               488   570      418       355
    Processed_potatoes      198   203      220       187
    Processed_Veg           360   365      337       334
    Fresh_fruit            1102  1137      957       674
    Cereals                1472  1582     1462      1494
    Beverages                57    73       53        47
    Soft_drinks            1374  1256     1572      1506
    Alcoholic_drinks        375   475      458       135
    Confectionery            54    64       62        41

``` r
#transpose with t()
t(x)
```

              Cheese Carcass_meat  Other_meat  Fish Fats_and_oils  Sugars
    England      105           245         685  147            193    156
    Wales        103           227         803  160            235    175
    Scotland     103           242         750  122            184    147
    N.Ireland     66           267         586   93            209    139
              Fresh_potatoes  Fresh_Veg  Other_Veg  Processed_potatoes 
    England               720        253        488                 198
    Wales                 874        265        570                 203
    Scotland              566        171        418                 220
    N.Ireland            1033        143        355                 187
              Processed_Veg  Fresh_fruit  Cereals  Beverages Soft_drinks 
    England              360         1102     1472        57         1374
    Wales                365         1137     1582        73         1256
    Scotland             337          957     1462        53         1572
    N.Ireland            334          674     1494        47         1506
              Alcoholic_drinks  Confectionery 
    England                 375             54
    Wales                   475             64
    Scotland                458             62
    N.Ireland               135             41

``` r
pca <- prcomp(t(x))
pca
```

    Standard deviations (1, .., p=4):
    [1] 3.241502e+02 2.127478e+02 7.387622e+01 3.175833e-14

    Rotation (n x k) = (17 x 4):
                                 PC1          PC2         PC3          PC4
    Cheese              -0.056955380  0.016012850  0.02394295 -0.694538519
    Carcass_meat         0.047927628  0.013915823  0.06367111  0.489884628
    Other_meat          -0.258916658 -0.015331138 -0.55384854  0.279023718
    Fish                -0.084414983 -0.050754947  0.03906481 -0.008483145
    Fats_and_oils       -0.005193623 -0.095388656 -0.12522257  0.076097502
    Sugars              -0.037620983 -0.043021699 -0.03605745  0.034101334
    Fresh_potatoes       0.401402060 -0.715017078 -0.20668248 -0.090972715
    Fresh_Veg           -0.151849942 -0.144900268  0.21382237 -0.039901917
    Other_Veg           -0.243593729 -0.225450923 -0.05332841  0.016719075
    Processed_potatoes  -0.026886233  0.042850761 -0.07364902  0.030125166
    Processed_Veg       -0.036488269 -0.045451802  0.05289191 -0.013969507
    Fresh_fruit         -0.632640898 -0.177740743  0.40012865  0.184072217
    Cereals             -0.047702858 -0.212599678 -0.35884921  0.191926714
    Beverages           -0.026187756 -0.030560542 -0.04135860  0.004831876
    Soft_drinks          0.232244140  0.555124311 -0.16942648  0.103508492
    Alcoholic_drinks    -0.463968168  0.113536523 -0.49858320 -0.316290619
    Confectionery       -0.029650201  0.005949921 -0.05232164  0.001847469

``` r
plot(pca)
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-23-1.png)

We can see how well our PCs are doing:

``` r
summary(pca)
```

    Importance of components:
                                PC1      PC2      PC3       PC4
    Standard deviation     324.1502 212.7478 73.87622 3.176e-14
    Proportion of Variance   0.6744   0.2905  0.03503 0.000e+00
    Cumulative Proportion    0.6744   0.9650  1.00000 1.000e+00

Let’s make our main PC pot results figure

``` r
library(ggplot2)

pca$x
```

                     PC1         PC2        PC3           PC4
    England   -144.99315   -2.532999 105.768945 -4.894696e-14
    Wales     -240.52915 -224.646925 -56.475555  5.700024e-13
    Scotland   -91.86934  286.081786 -44.415495 -7.460785e-13
    N.Ireland  477.39164  -58.901862  -4.877895  2.321303e-13

``` r
# Plot PC1 vs PC2 with ggplot
ggplot(pca$x) +
  aes(x = PC1, y = PC2) +
  geom_point(size = 3, col = c("orange","red","blue","darkgreen"))
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-25-1.png)

Variable Loadings plot (a.k.a. as a Weight Plot or Contribution plot),
or how the original variables contribute to the PC1 axis

``` r
pca$rotation
```

                                 PC1          PC2         PC3          PC4
    Cheese              -0.056955380  0.016012850  0.02394295 -0.694538519
    Carcass_meat         0.047927628  0.013915823  0.06367111  0.489884628
    Other_meat          -0.258916658 -0.015331138 -0.55384854  0.279023718
    Fish                -0.084414983 -0.050754947  0.03906481 -0.008483145
    Fats_and_oils       -0.005193623 -0.095388656 -0.12522257  0.076097502
    Sugars              -0.037620983 -0.043021699 -0.03605745  0.034101334
    Fresh_potatoes       0.401402060 -0.715017078 -0.20668248 -0.090972715
    Fresh_Veg           -0.151849942 -0.144900268  0.21382237 -0.039901917
    Other_Veg           -0.243593729 -0.225450923 -0.05332841  0.016719075
    Processed_potatoes  -0.026886233  0.042850761 -0.07364902  0.030125166
    Processed_Veg       -0.036488269 -0.045451802  0.05289191 -0.013969507
    Fresh_fruit         -0.632640898 -0.177740743  0.40012865  0.184072217
    Cereals             -0.047702858 -0.212599678 -0.35884921  0.191926714
    Beverages           -0.026187756 -0.030560542 -0.04135860  0.004831876
    Soft_drinks          0.232244140  0.555124311 -0.16942648  0.103508492
    Alcoholic_drinks    -0.463968168  0.113536523 -0.49858320 -0.316290619
    Confectionery       -0.029650201  0.005949921 -0.05232164  0.001847469

``` r
ggplot(pca$rotation) +
  aes(x = PC1, 
      y = (rownames(pca$rotation))) +
  geom_col()
```

![](Class07_Quarto_CaesarDLF_files/figure-commonmark/unnamed-chunk-26-1.png)
