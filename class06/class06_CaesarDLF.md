# Class 06:R functions
Caesar De La Fuente

## Background

All functions in R have at least three things:

- a *name* (we pick this and use it to call a function)
- input *arguments* (one or more comma separated inputs)
- the *body* (the lines of R code that do the work of the function)

## A first function

Let’s write a function to add some numbers

``` r
add <- function(x, y = 0, z = 1) {
  x + y
}
```

Let’s test it out

``` r
add(1, 100)
```

    [1] 101

``` r
add(c(1,2,10), 100)
```

    [1] 101 102 110

``` r
add(100)
```

    [1] 100

Function arguments can be *required* or *optional*. This just means that
they have a default fall back value that is used if user does not supply
one (like our `y` input above)

But what if I wanted to run our `add()` function on three inputs?

``` r
add <- function(x, y = 0, z = 1) {
  x + y + z
}

add(1, 100, 1)
```

    [1] 102

``` r
add(c(100,100,100))
```

    [1] 101 101 101

``` r
add(c(100,2, 1))
```

    [1] 101   3   2

Side note: R has the ability to take any number of inputs that you don’t
have to spell out like our `x`, `y`, and `z` via `...` called “dots” or
elipses

``` r
add_silly <- function(x, y = 0, z = 0) {
  ans <- x + y + z
  x
  return(ans)
}
```

``` r
add_silly(1,100)
```

    [1] 101

We can explicitly output or **return** a value from a function with the
special function `return()`.

## A DNA sequence generator

Write a wee function to generate random nucleotide sequences of a user
specified length.

A useful function in base R is `sample()`.

``` r
sample(x = 1:10, size = 1)
```

    [1] 3

Let’s make a random di-nucleotide sequence generator.

``` r
sample(c("A","C","T","G"), size = 15, replace = TRUE, prob = c(0.25,0.25,0.25,0.25))
```

     [1] "G" "T" "A" "A" "C" "T" "A" "A" "G" "T" "T" "T" "A" "A" "T"

Now let’s make it a function so we made our snipet of code start to
work.

``` r
generate_dna <- function(seqlength = 24) {
  sample(c("A","C","T","G"), size = seqlength, replace = TRUE)
}
```

``` r
generate_dna(9)
```

    [1] "A" "G" "G" "G" "G" "A" "G" "T" "C"

### Optional format switch

At the minute, our function returns sequences like this one (“G” “G” “C”
“A” “A” “T”) i.e. a multi-element character vector with on nucleotide
per element of the vector.

We may want it to look like this “GGCAAT”, which will likely be more
useful.

A base R function that might help is here is `paste()`.

``` r
paste(generate_dna(15), collapse = "")
```

    [1] "TCGGCTCTCGACGTG"

``` r
generate_dna <- function(seqlength = 24) {
  n <- sample(c("A","C","T","G"), size = seqlength, replace = TRUE)
  paste(n, collapse = "")
}

generate_dna()
```

    [1] "CCTTAACGAGAATTTGCACACTTT"

We want to allow the user to pick the format, for this we can use a
TRUE/FALSE kind of input argument…

``` r
generate_dna <- function(seqlength = 24, fasta = TRUE) {
  
  n <- sample(c("A","C","T","G"), size = seqlength, replace = TRUE)
  cat("Hello...")
  
  if(fasta) {
    cat("...is it me you're looking for...")
    paste(n, collapse = "")
  }
}
```

``` r
generate_dna(6, fasta = TRUE)
```

    Hello......is it me you're looking for...

    [1] "TTTTGC"

This is useless now because of where we placed the n vector

``` r
generate_dna <- function(seqlength = 24, fasta = TRUE) {
  
  n <- sample(c("A","C","T","G"), size = seqlength, replace = TRUE)
  cat("Hello...")
  
  if(fasta) {
    cat("...is it me you're looking for...")
    paste(n, collapse = "")
  }
  n <- "I can see it in your eyes"
  return(n)
}
```

Let’s actually print out the proper FASTA format

``` r
generate_dna <- function(seqlength = 24, fasta = TRUE) {
  
  n <- sample(c("A","C","T","G"), size = seqlength, replace = TRUE)

  if(fasta) {
    id <- paste(">len", seqlength, sep="")
    paste(sep = "\n")
    n <-paste(n, collapse ="")
    
    cat(id, n, sep = "\n")
  }
}
```

``` r
generate_dna(6, fasta = TRUE)
```

    >len6
    CGTCTG

> Q. Write a function that’s called `generate_protein()` that makes
> random peptide sequences of a user specified length in FASTA format

``` r
generate_protein <- function(peplength = 10, fasta = TRUE) {
  
  amino_acids <- sample(c("A", "R", "N", "D", "C", "Q", "E", "G", "H", "I", "L", "K", "M", "F", "P", "S", "T", "W", "Y", "V"), size = peplength, replace = TRUE)

  if(fasta) {
    id <- paste(">protein", peplength, sep = "")
    paste(sep = "\n")
    amino_acids <-paste(amino_acids, collapse = "")
    
    cat(id, sep = "\n", amino_acids)
  }
  
  return(amino_acids)
  
}
```

``` r
generate_protein(25, fasta = TRUE)
```

    >protein25
    NEKPAWRDCQLVEYVECPGMHDHDG

    [1] "NEKPAWRDCQLVEYVECPGMHDHDG"

> Q. Use our new `generate_protein()` function to make a series of
> random protein sequences rangining from 6 to 13 amino acids in length

The right way to randomly generating a length from 6 to 13 amino acids
utilize for() loops or sapply()

``` r
for (i in 6:13) {
  x <- generate_protein(i)
}
```

    >protein6
    IYDATF
    >protein7
    DWQIVHQ
    >protein8
    CHVGDYIR
    >protein9
    SRVPPALSE
    >protein10
    VKPEIALQFF
    >protein11
    NFKDRSSAGIT
    >protein12
    ISACLYRDKFTA
    >protein13
    HSRAMWSHMWWQT

``` r
sapply(6:13, generate_protein)
```

    >protein6
    VIWLWM
    >protein7
    ETKFHGQ
    >protein8
    FRIHRCED
    >protein9
    GYCPMRRFY
    >protein10
    YANYEHMSKQ
    >protein11
    CPNTIGFHTIW
    >protein12
    MREFRDRYVMRK
    >protein13
    DHWMHWCFSFHHG

    [1] "VIWLWM"        "ETKFHGQ"       "FRIHRCED"      "GYCPMRRFY"    
    [5] "YANYEHMSKQ"    "CPNTIGFHTIW"   "MREFRDRYVMRK"  "DHWMHWCFSFHHG"

> Q. Are these sequences unique in Nature? To test this we will BLASTp
> all of them against the NR database.

| Length    | Coverage | %Ide  | Unique |
|-----------|----------|-------|--------|
| protein6  | 100      | 100   | No     |
| protein7  | 100      | 100   | No     |
| protein8  | 100      | 100   | No     |
| protein9  | 99       | 89    | yes    |
| protein10 | 100      | 80    | Yes    |
| protein11 | 100      | 90.91 | Yes    |
| protein12 | 92       | 81.82 | Yes    |
| protein13 | 77       | 90    | Yes    |

> Q. Why is 9 amino acids optimal for innate immunity?

MHC Class I and II possess peptide sensors designed for 8-9 amino acids.
That is because that is the optimally-smallest peptide range for the
chance of unique peptides showing up, as we can see with our BLASTp
results. Any shorter, and the MHC would enable the downstream targetting
of common/non-unique peptide signals far too often and the innate immune
system would likely become poisonous, or perhaps an autoimmune disease.
