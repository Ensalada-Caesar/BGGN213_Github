# Class 09 - Structural Bioinformatics (pt. 1)
Caesar De La Fuente

## Background

The [PDB database](https://www.rcsb.org/) is the main repository of
biomolecular data:

We can “scrape” the PDB statistics data from
https://www.rcsb.org/statistics/summary with the **datapasta** package.

## Introduction to PDB

> Q1: What percentage of structures in the PDB are solved by X-Ray and
> Electron Microscopy.

``` r
#X-ray total
Xray_total <- sum(pdb_data$Xray[7])

#EM total
EM_total <- sum(pdb_data$EM[7])

#Structure total
Structure_total <- sum(pdb_data$Total[7])

#Percent of structures solved by X-ray
(Xray_total) / Structure_total
```

    [1] 0.7955731

``` r
#Percent of structures solved by EM
(EM_total) / Structure_total
```

    [1] 0.1446157

``` r
#THE BARRY WAY
total.ind <- pdb_data$Molecular.Type == "Total"

n.xray <- pdb_data$Xray[total.ind]
n.em <- pdb_data$EM[total.ind]
n.total <- pdb_data$Total[total.ind]

round(n.xray/n.total * 100,2)
```

    [1] 79.56

``` r
round(n.em/n.total * 100,2)
```

    [1] 14.46

79.56% of structures are from X-ray.

14.46% of structures are from EM.

> Q2: What proportion of structures in the PDB are protein?

``` r
#Protein only
Protein_only_total <- pdb_data[1,"Total"]

#Percent of structures that are protein only
Protein_only_total / Structure_total
```

    [1] 0.8568844

85.69% of structures are protein only.

> Q3.1: What percent of known protein sequences have a known protein
> structure?

``` r
round(224496 / 149430635 * 100, 2)
```

    [1] 0.15

0.15% of proteins have structure.

> Q3.2: Type HIV in the PDB website search box on the home page and
> determine how many HIV-1 protease structures are in the current PDB?

When you specify PDB for Hydrolases, you get 1,393 HIV-1 protease
structures.

## Mol-star viewer

An image from Mol-star of HIV-protease (HIV-PR)

![HIV-PR is a homo-dimer with two chains](1HSG.png) \>Q4: Water
molecules normally have 3 atoms. Why do we see just one atom per water
molecule in this structure?

Because hydrogen atoms are too weak to signal in crystallography but
oxygen is fine.

> Q5: There is a critical “conserved” water molecule in the binding
> site. Can you identify this water molecule? What residue number does
> this water molecule have

![HIV-PR with its active site and an important water molecule in
spacefill](1HSG_active_spacefill.png)

The conserved oxygen atom from Water Residue 308 is pictured above.

> Q6: Generate and save a figure clearly showing the two distinct chains
> of HIV-protease along with the ligand. You might also consider showing
> the catalytic residues ASP 25 in each chain and the critical water (we
> recommend “Ball & Stick” for these side-chains). Add this figure to
> your Quarto document.

![Molecular surface display of HIV-PR with its active site highlighted
and the entry for drug inhibition displayed (cavity in
structure)](1HSG_molecular_activesite.png)

## Reading structural data in R

We can use the **bio3d package** to work with structural data in R:

``` r
library(bio3d)

hiv <- read.pdb("1HSG")
```

      Note: Accessing on-line PDB file

``` r
hiv
```

     Call:  read.pdb(file = "1HSG")

       Total Models#: 1
         Total Atoms#: 1686,  XYZs#: 5058  Chains#: 2  (values: A B)

         Protein Atoms#: 1514  (residues/Calpha atoms#: 198)
         Nucleic acid Atoms#: 0  (residues/phosphate atoms#: 0)

         Non-protein/nucleic Atoms#: 172  (residues: 128)
         Non-protein/nucleic resid values: [ HOH (127), MK1 (1) ]

       Protein sequence:
          PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGIGGFIKVRQYD
          QILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNFPQITLWQRPLVTIKIGGQLKE
          ALLDTGADDTVLEEMSLPGRWKPKMIGGIGGFIKVRQYDQILIEICGHKAIGTVLVGPTP
          VNIIGRNLLTQIGCTLNF

    + attr: atom, xyz, seqres, helix, sheet,
            calpha, remark, call

> Q7: How many amino acid residues are there in this pdb object?

198 a.a. residues

> Q8: Name one of the two non-protein residues?

HOH and MK1

> Q9: How many protein chains are in this structure?

2 chains

``` r
head(hiv$atom)
```

      type eleno elety  alt resid chain resno insert      x      y     z o     b
    1 ATOM     1     N <NA>   PRO     A     1   <NA> 29.361 39.686 5.862 1 38.10
    2 ATOM     2    CA <NA>   PRO     A     1   <NA> 30.307 38.663 5.319 1 40.62
    3 ATOM     3     C <NA>   PRO     A     1   <NA> 29.760 38.071 4.022 1 42.64
    4 ATOM     4     O <NA>   PRO     A     1   <NA> 28.600 38.302 3.676 1 43.40
    5 ATOM     5    CB <NA>   PRO     A     1   <NA> 30.508 37.541 6.342 1 37.87
    6 ATOM     6    CG <NA>   PRO     A     1   <NA> 29.296 37.591 7.162 1 38.40
      segid elesy charge
    1  <NA>     N   <NA>
    2  <NA>     C   <NA>
    3  <NA>     C   <NA>
    4  <NA>     O   <NA>
    5  <NA>     C   <NA>
    6  <NA>     C   <NA>

``` r
pdbseq(hiv)
```

      1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20 
    "P" "Q" "I" "T" "L" "W" "Q" "R" "P" "L" "V" "T" "I" "K" "I" "G" "G" "Q" "L" "K" 
     21  22  23  24  25  26  27  28  29  30  31  32  33  34  35  36  37  38  39  40 
    "E" "A" "L" "L" "D" "T" "G" "A" "D" "D" "T" "V" "L" "E" "E" "M" "S" "L" "P" "G" 
     41  42  43  44  45  46  47  48  49  50  51  52  53  54  55  56  57  58  59  60 
    "R" "W" "K" "P" "K" "M" "I" "G" "G" "I" "G" "G" "F" "I" "K" "V" "R" "Q" "Y" "D" 
     61  62  63  64  65  66  67  68  69  70  71  72  73  74  75  76  77  78  79  80 
    "Q" "I" "L" "I" "E" "I" "C" "G" "H" "K" "A" "I" "G" "T" "V" "L" "V" "G" "P" "T" 
     81  82  83  84  85  86  87  88  89  90  91  92  93  94  95  96  97  98  99   1 
    "P" "V" "N" "I" "I" "G" "R" "N" "L" "L" "T" "Q" "I" "G" "C" "T" "L" "N" "F" "P" 
      2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20  21 
    "Q" "I" "T" "L" "W" "Q" "R" "P" "L" "V" "T" "I" "K" "I" "G" "G" "Q" "L" "K" "E" 
     22  23  24  25  26  27  28  29  30  31  32  33  34  35  36  37  38  39  40  41 
    "A" "L" "L" "D" "T" "G" "A" "D" "D" "T" "V" "L" "E" "E" "M" "S" "L" "P" "G" "R" 
     42  43  44  45  46  47  48  49  50  51  52  53  54  55  56  57  58  59  60  61 
    "W" "K" "P" "K" "M" "I" "G" "G" "I" "G" "G" "F" "I" "K" "V" "R" "Q" "Y" "D" "Q" 
     62  63  64  65  66  67  68  69  70  71  72  73  74  75  76  77  78  79  80  81 
    "I" "L" "I" "E" "I" "C" "G" "H" "K" "A" "I" "G" "T" "V" "L" "V" "G" "P" "T" "P" 
     82  83  84  85  86  87  88  89  90  91  92  93  94  95  96  97  98  99 
    "V" "N" "I" "I" "G" "R" "N" "L" "L" "T" "Q" "I" "G" "C" "T" "L" "N" "F" 

``` r
library(bio3dview)
library(NGLVieweR)

# view.pdb(hiv)
```

``` r
asp <- atom.select(hiv, resno = 25)

# view.pdb(hiv, highlight = asp, highlight.style = "spacefill", backgroundColor = "pink")
```

## Predict protein dynamics

Let’s predict the internal dynamics and flexibility of ADK:

> Q10. Which of the packages above is found only on BioConductor and not
> CRAN?

msa

> Q11. Which of the above packages is not found on BioConductor or
> CRAN?:

bio3dview

> Q12. True or False? Functions from the pak package can be used to
> install packages from GitHub and BitBucket?

True

## Part 2 of Class 9
