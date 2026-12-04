# Class 8: Mini-Project
Caesar De La Fuente

# Background

## Exploratory Data Analysis of Fine Needle Aspiration (FNA) of a Breast Mass

The goal of today’s project is to analyze breast cancer pathology data,
which describes traits such as radius, area of a nucleus, smoothness,
etc. from a pathologist’s diagnosis.

# Data Import

``` r
# Save your input data file into your Project directory
fna.data <- read.csv("WisconsinCancer.csv")

# Complete the following code to input the data and store as wisc.df
wisc.df <- data.frame(fna.data, row.names=1)
head(wisc.df, 4)
```

             diagnosis radius_mean texture_mean perimeter_mean area_mean
    842302           M       17.99        10.38         122.80    1001.0
    842517           M       20.57        17.77         132.90    1326.0
    84300903         M       19.69        21.25         130.00    1203.0
    84348301         M       11.42        20.38          77.58     386.1
             smoothness_mean compactness_mean concavity_mean concave.points_mean
    842302           0.11840          0.27760         0.3001             0.14710
    842517           0.08474          0.07864         0.0869             0.07017
    84300903         0.10960          0.15990         0.1974             0.12790
    84348301         0.14250          0.28390         0.2414             0.10520
             symmetry_mean fractal_dimension_mean radius_se texture_se perimeter_se
    842302          0.2419                0.07871    1.0950     0.9053        8.589
    842517          0.1812                0.05667    0.5435     0.7339        3.398
    84300903        0.2069                0.05999    0.7456     0.7869        4.585
    84348301        0.2597                0.09744    0.4956     1.1560        3.445
             area_se smoothness_se compactness_se concavity_se concave.points_se
    842302    153.40      0.006399        0.04904      0.05373           0.01587
    842517     74.08      0.005225        0.01308      0.01860           0.01340
    84300903   94.03      0.006150        0.04006      0.03832           0.02058
    84348301   27.23      0.009110        0.07458      0.05661           0.01867
             symmetry_se fractal_dimension_se radius_worst texture_worst
    842302       0.03003             0.006193        25.38         17.33
    842517       0.01389             0.003532        24.99         23.41
    84300903     0.02250             0.004571        23.57         25.53
    84348301     0.05963             0.009208        14.91         26.50
             perimeter_worst area_worst smoothness_worst compactness_worst
    842302            184.60     2019.0           0.1622            0.6656
    842517            158.80     1956.0           0.1238            0.1866
    84300903          152.50     1709.0           0.1444            0.4245
    84348301           98.87      567.7           0.2098            0.8663
             concavity_worst concave.points_worst symmetry_worst
    842302            0.7119               0.2654         0.4601
    842517            0.2416               0.1860         0.2750
    84300903          0.4504               0.2430         0.3613
    84348301          0.6869               0.2575         0.6638
             fractal_dimension_worst
    842302                   0.11890
    842517                   0.08902
    84300903                 0.08758
    84348301                 0.17300

## We want to remove the `diagnosis` column within the data frame since it ‘spoils’ the answer to whether our samples are malignant or benign

``` r
# We can use -1 here to remove the first column
wisc.data <- wisc.df[,-1]
```

## But we still want the diagnosis data, so let’s save it as a separate, factored vector

``` r
# Create diagnosis vector for later 
diagnosis <- factor(wisc.df$diagnosis)
```

# Exploratory Data Analysis

> Q1. How many observations are in this dataset?

``` r
#Find the dimensions of the data set
dim(wisc.data)
```

    [1] 569  30

``` r
#Or you could do it one-by-one

#Number of patients
nrow(wisc.data)
```

    [1] 569

``` r
#Number of observations measured
ncol(wisc.data)
```

    [1] 30

> Q2. How many of the observations have a malignant diagnosis?

``` r
#Used the factored diagnosis to see how many patients have malignant or benign diagnosis
summary(diagnosis)
```

      B   M 
    357 212 

``` r
table(diagnosis)
```

    diagnosis
      B   M 
    357 212 

> Q3. How many variables/features in the data are suffixed with \_mean?

``` r
#Get the column names
colnames(wisc.data)
```

     [1] "radius_mean"             "texture_mean"           
     [3] "perimeter_mean"          "area_mean"              
     [5] "smoothness_mean"         "compactness_mean"       
     [7] "concavity_mean"          "concave.points_mean"    
     [9] "symmetry_mean"           "fractal_dimension_mean" 
    [11] "radius_se"               "texture_se"             
    [13] "perimeter_se"            "area_se"                
    [15] "smoothness_se"           "compactness_se"         
    [17] "concavity_se"            "concave.points_se"      
    [19] "symmetry_se"             "fractal_dimension_se"   
    [21] "radius_worst"            "texture_worst"          
    [23] "perimeter_worst"         "area_worst"             
    [25] "smoothness_worst"        "compactness_worst"      
    [27] "concavity_worst"         "concave.points_worst"   
    [29] "symmetry_worst"          "fractal_dimension_worst"

``` r
#Use grep() to select which columns have "_mean" in their name
mean_columns <- grep("_mean", x = colnames(wisc.data), ignore.case = FALSE, fixed = FALSE)

#Use length() to summate the columns that have "_mean" to get a number of variables
length(mean_columns)
```

    [1] 10

## Principal Component Analysis

Check the means and standard deviations of all the columns

``` r
# Check column means and standard deviations
wisc_means <- colMeans(wisc.data)

wisc_sd <- apply(wisc.data,2,sd)
```

## Principal Component Analysis

Perform the PCA with `prcomp()` and setting `scale = TRUE` as an
argument within:

``` r
# Perform PCA on wisc.data by completing the following code.
prcomp(wisc.data)
```

    Standard deviations (1, .., p=30):
     [1] 6.661701e+02 8.549912e+01 2.652987e+01 7.392478e+00 6.315854e+00
     [6] 1.733375e+00 1.347342e+00 6.094807e-01 3.943521e-01 2.899331e-01
    [11] 1.777891e-01 8.658733e-02 5.622861e-02 4.649198e-02 3.642168e-02
    [16] 2.530354e-02 1.936190e-02 1.533524e-02 1.358615e-02 1.281328e-02
    [21] 8.837998e-03 7.590202e-03 5.909084e-03 5.328721e-03 4.018254e-03
    [26] 3.534154e-03 1.918458e-03 1.687573e-03 1.415950e-03 8.378528e-04

    Rotation (n x k) = (30 x 30):
                                      PC1           PC2           PC3           PC4
    radius_mean             -5.086232e-03  9.287056e-03  1.234258e-02  3.423805e-02
    texture_mean            -2.196570e-03 -2.881607e-03  6.354979e-03  3.624151e-01
    perimeter_mean          -3.507633e-02  6.274808e-02  7.166948e-02  3.292814e-01
    area_mean               -5.168265e-01  8.518237e-01  2.789442e-02 -3.941225e-02
    smoothness_mean         -4.236945e-06 -1.481944e-05 -7.265968e-05  3.441530e-04
    compactness_mean        -4.052600e-05 -2.688622e-06 -1.017543e-04  3.004899e-03
    concavity_mean          -8.193995e-05  7.514196e-05 -2.659897e-04  3.407791e-03
    concave.points_mean     -4.778078e-05  4.635010e-05 -3.604718e-05  1.247250e-03
    symmetry_mean           -7.078043e-06 -2.524304e-05 -1.412910e-04  9.668097e-04
    fractal_dimension_mean   2.621553e-06 -1.611971e-05 -5.063770e-05  1.991948e-04
    radius_se               -3.137425e-04 -5.386928e-05 -6.061567e-03  4.086188e-03
    texture_se               6.509840e-05  3.483704e-04 -6.233776e-03  2.263987e-02
    perimeter_se            -2.236342e-03  8.196408e-04 -4.385604e-02  4.985653e-02
    area_se                 -5.572717e-02  7.511125e-03 -9.902459e-01  1.019803e-01
    smoothness_se            8.056460e-07  1.494381e-06 -4.344714e-05 -6.691146e-06
    compactness_se          -5.519182e-06  1.273580e-05 -1.276587e-04  8.932630e-04
    concavity_se            -8.870945e-06  2.869210e-05 -2.073658e-04  9.953289e-04
    concave.points_se       -3.279150e-06  9.360075e-06 -4.788551e-05  2.345609e-04
    symmetry_se              1.241018e-06  1.226474e-05 -1.144113e-04  1.245284e-04
    fractal_dimension_se     8.545308e-08  2.896838e-07 -2.431584e-05  6.724128e-05
    radius_worst            -7.154733e-03 -5.686733e-04  1.556599e-02  6.189994e-02
    texture_worst           -3.067366e-03 -1.321526e-02  3.154462e-02  5.420574e-01
    perimeter_worst         -4.945764e-02 -1.859611e-04  9.231338e-02  6.668165e-01
    area_worst              -8.520634e-01 -5.197424e-01  3.931868e-02 -3.876915e-02
    smoothness_worst        -6.420055e-06 -7.685657e-05  4.213074e-05  7.219276e-04
    compactness_worst       -1.012759e-04 -2.561041e-04  7.648332e-04  1.036196e-02
    concavity_worst         -1.689286e-04 -1.754715e-04  8.465522e-04  1.156181e-02
    concave.points_worst    -7.366582e-05 -3.050517e-05  3.335964e-04  2.994674e-03
    symmetry_worst          -1.789863e-05 -1.570428e-04  3.499930e-04  2.640852e-03
    fractal_dimension_worst -1.613562e-06 -5.530717e-05  4.093717e-05  9.086973e-04
                                      PC5           PC6           PC7           PC8
    radius_mean             -3.545611e-02 -1.312131e-01  3.351319e-02  7.549246e-02
    texture_mean             4.431875e-01 -2.134861e-01 -7.842535e-01  6.874056e-02
    perimeter_mean          -3.133829e-01 -8.403242e-01  1.890747e-01 -8.396423e-02
    area_mean                4.603781e-02  5.234681e-02 -7.337873e-03  3.009925e-03
    smoothness_mean         -5.790194e-04 -4.065024e-04  1.607970e-03 -3.436586e-03
    compactness_mean        -2.526399e-03 -1.015278e-03  2.771078e-04 -1.557315e-02
    concavity_mean          -2.195207e-03  2.756001e-04  1.023655e-03 -1.925126e-02
    concave.points_mean     -1.131967e-03 -5.763469e-04  9.054547e-04 -9.072957e-03
    symmetry_mean           -9.370142e-04 -1.794445e-04  5.982981e-04 -9.149813e-03
    fractal_dimension_mean  -2.070280e-04  2.199839e-04 -4.256196e-05 -3.009033e-03
    radius_se               -2.933862e-03 -8.455856e-04 -1.538264e-02 -8.412641e-02
    texture_se               3.754345e-02 -1.240140e-02  6.668673e-02 -5.872815e-01
    perimeter_se            -3.572753e-02  9.480564e-02 -1.485486e-01 -7.778942e-01
    area_se                 -5.080457e-02 -2.311667e-02  2.259775e-02  4.223408e-02
    smoothness_se            5.180377e-05 -1.499895e-05 -2.371771e-04 -1.606861e-03
    compactness_se          -5.245799e-04 -3.599305e-04 -1.274055e-03 -8.680454e-03
    concavity_se            -5.768399e-04 -3.838405e-04 -1.410369e-03 -1.179085e-02
    concave.points_se       -2.255985e-04 -4.256162e-04 -5.216147e-04 -3.995361e-03
    symmetry_se             -6.113220e-05 -4.117119e-05 -7.137731e-04 -5.548644e-03
    fractal_dimension_se    -4.644216e-05 -1.001355e-04 -1.945725e-04 -1.440552e-03
    radius_worst            -5.314477e-02 -7.498072e-02  4.539017e-02  1.294293e-01
    texture_worst            6.125743e-01  1.211673e-01  5.520241e-01 -1.601587e-02
    perimeter_worst         -5.641030e-01  4.446305e-01 -1.170156e-01  7.323961e-02
    area_worst               1.845255e-02 -2.018068e-02  1.831694e-03 -5.010772e-03
    smoothness_worst        -4.650625e-04  1.478715e-03  3.947041e-03  2.137046e-03
    compactness_worst       -6.096474e-03  9.485698e-03  7.743903e-03  8.596435e-03
    concavity_worst         -6.165302e-03  1.045111e-02  1.088221e-02  5.960173e-03
    concave.points_worst    -2.411572e-03  1.596820e-03  4.241569e-03 -4.069005e-04
    symmetry_worst          -1.883242e-03  5.478524e-03  7.037995e-03  7.690202e-03
    fractal_dimension_worst -5.195813e-04  1.237266e-03  1.170677e-03  9.480383e-05
                                     PC9          PC10         PC11          PC12
    radius_mean             -0.350549264  0.1395598523 -0.419346972  0.7351419312
    texture_mean             0.004083764  0.0766679112  0.029016845 -0.0017704039
    perimeter_mean           0.132828034 -0.0892113884  0.002688853 -0.0817809788
    area_mean               -0.003829161  0.0019557137  0.003445145 -0.0014629717
    smoothness_mean          0.008226981 -0.0044468527  0.029136936 -0.0463391435
    compactness_mean         0.056314831 -0.0299475404  0.116711657 -0.0944692077
    concavity_mean           0.070229702 -0.0279441150  0.185699905  0.0335666920
    concave.points_mean      0.019249810 -0.0104362500  0.057720942 -0.0475382102
    symmetry_mean            0.014989586 -0.0082780017  0.051727649 -0.0552351985
    fractal_dimension_mean   0.007638594 -0.0045428052  0.019213716 -0.0152406056
    radius_se               -0.091512791 -0.0322073955  0.105998470 -0.0642159672
    texture_se               0.016243258  0.7912956712  0.140864382 -0.0041237990
    perimeter_se            -0.190207008 -0.5485016324 -0.087721535  0.0676048261
    area_se                  0.004478070  0.0203427164  0.001448692 -0.0011586962
    smoothness_se            0.001023792  0.0004451913  0.003857239 -0.0043240936
    compactness_se           0.018936280 -0.0066483017  0.040176723  0.0313125859
    concavity_se             0.025213364 -0.0098846788  0.078892869  0.1255065141
    concave.points_se        0.002904144 -0.0026344483  0.008563099  0.0143712028
    symmetry_se              0.001763819  0.0010619340  0.009721561 -0.0065153714
    fractal_dimension_se     0.002105483 -0.0006298130  0.006241150  0.0021379693
    radius_worst            -0.860507446  0.0283270491  0.421861885 -0.1681283516
    texture_worst           -0.002110473 -0.0944156308 -0.032737984  0.0004464602
    perimeter_worst          0.038600721  0.0841866696 -0.026505962  0.0026330325
    area_worst               0.004099787 -0.0031093702 -0.001756321  0.0009190004
    smoothness_worst         0.011429636 -0.0117730197  0.053602201 -0.0593045367
    compactness_worst        0.156279540 -0.0854753911  0.393362884  0.1246131763
    concavity_worst          0.191177497 -0.1004119218  0.592901605  0.5972450840
    concave.points_worst     0.030929351 -0.0284427473  0.114283667  0.0227020609
    symmetry_worst           0.020289050 -0.0297280861  0.126297595 -0.0698326847
    fractal_dimension_worst  0.017659168 -0.0121927540  0.056773865 -0.0002223457
                                     PC13          PC14          PC15          PC16
    radius_mean             -0.2180871820  0.0810260113 -0.1378655594 -1.419571e-01
    texture_mean            -0.0042305884  0.0019847126  0.0070754394 -3.717726e-03
    perimeter_mean           0.0251180394 -0.0052286577  0.0134434455  2.068412e-02
    area_mean                0.0002009884 -0.0003383652  0.0001895952  7.162363e-05
    smoothness_mean         -0.0052526640  0.0361161370 -0.0537159784 -2.441512e-01
    compactness_mean        -0.0877581594 -0.0254306035 -0.0961467980 -1.731327e-01
    concavity_mean           0.2243783064  0.1287613142 -0.1067756244 -1.639161e-01
    concave.points_mean      0.0404419791  0.0548374336 -0.0750229010 -3.118704e-01
    symmetry_mean           -0.1151133617  0.3263590516 -0.0524186368 -9.203110e-02
    fractal_dimension_mean  -0.0090381281 -0.0023905313 -0.0131995161 -3.653975e-02
    radius_se                0.0966326953  0.1464353064 -0.9244962750  1.751477e-01
    texture_se              -0.0227283852 -0.0098545803  0.0378188038 -4.741830e-03
    perimeter_se            -0.0263044655 -0.0139810594  0.0857009464 -1.640856e-02
    area_se                  0.0002313752 -0.0002257443  0.0017822381 -3.941232e-04
    smoothness_se            0.0025364569  0.0002038744 -0.0157517228 -2.723359e-02
    compactness_se          -0.0381654059 -0.0461430983 -0.0490555493  7.145376e-02
    concavity_se             0.1392820855  0.0509256883 -0.0588786230  9.666475e-02
    concave.points_se        0.0120723947  0.0037627469 -0.0164236829 -6.302455e-02
    symmetry_se             -0.0381570258  0.0842645063  0.0119559471  4.420327e-02
    fractal_dimension_se     0.0006226377 -0.0051531579 -0.0134453974  6.627547e-03
    radius_worst             0.0310629219 -0.0631338895  0.1228554270  1.471860e-02
    texture_worst            0.0044677181 -0.0001617705 -0.0074642524  2.331825e-03
    perimeter_worst          0.0033522987  0.0040759541 -0.0102334959 -6.735664e-04
    area_worst              -0.0002872759  0.0002141225 -0.0002620854 -4.673467e-05
    smoothness_worst        -0.0073421338  0.0283201064 -0.0601702395 -3.914969e-01
    compactness_worst       -0.7400348436 -0.4156383332 -0.1330178777  3.332145e-02
    concavity_worst          0.3354051532  0.0988608381  0.1292305779  1.050755e-01
    concave.points_worst    -0.0032942713  0.0473907070 -0.0280515569 -7.217280e-01
    symmetry_worst          -0.4247455100  0.7998961661  0.1553271824  1.265028e-01
    fractal_dimension_worst -0.0641650534 -0.0483413296 -0.0176897423 -3.489264e-02
                                     PC17          PC18          PC19          PC20
    radius_mean              0.0442129324  8.972923e-02  2.100577e-02  8.010744e-02
    texture_mean            -0.0017441188 -1.414589e-04  1.249605e-03 -2.128537e-04
    perimeter_mean          -0.0108282412 -1.377757e-02 -6.163569e-04 -1.093980e-02
    area_mean                0.0001332467  1.132793e-06 -1.202998e-04 -1.224088e-04
    smoothness_mean         -0.1300306077  3.062122e-01  1.971070e-01 -6.494588e-02
    compactness_mean         0.1804131290  2.870996e-01  5.531534e-02 -4.294703e-02
    concavity_mean           0.4326525595  1.994511e-01  4.200635e-02  6.672359e-01
    concave.points_mean      0.0388939443 -1.383885e-02 -4.447655e-02  3.289252e-01
    symmetry_mean            0.0216862037  4.383049e-01 -7.636283e-01 -2.223828e-01
    fractal_dimension_mean   0.0376425779  8.099578e-02  4.409136e-02 -2.331711e-02
    radius_se               -0.1642468092 -1.462556e-01  2.287318e-02 -4.392841e-02
    texture_se              -0.0095881975 -6.127573e-03  2.361916e-03 -3.206845e-03
    perimeter_se             0.0025343087  1.472572e-02  1.302777e-03  9.112725e-03
    area_se                  0.0006733421  1.806670e-04 -1.423550e-04 -7.441062e-05
    smoothness_se            0.0053216311  3.788615e-02  5.342103e-02 -3.779526e-02
    compactness_se           0.3313996758 -1.848067e-02  5.568073e-02 -2.256497e-01
    concavity_se             0.6768770709  2.132361e-02  1.715907e-01 -4.431202e-01
    concave.points_se        0.1005279015 -5.366082e-02  1.708807e-03 -1.116694e-01
    symmetry_se              0.0405424525 -5.415043e-02  1.230772e-01  1.246467e-02
    fractal_dimension_se     0.0535339202  8.386797e-03  1.456691e-02 -3.879888e-02
    radius_worst             0.0225143677  5.922774e-03 -1.310097e-02 -4.691791e-03
    texture_worst            0.0019316477  4.866743e-04 -1.017352e-03  1.860360e-04
    perimeter_worst          0.0005414534  6.136058e-04  5.697267e-04 -3.177730e-04
    area_worst              -0.0001309177 -4.231436e-05  6.085336e-05  4.941523e-05
    smoothness_worst        -0.2601895141  4.120304e-01  4.694748e-01 -2.491511e-01
    compactness_worst        0.0624843150  4.056381e-03 -2.957534e-02  9.921818e-02
    concavity_worst         -0.2698040197  1.164026e-02 -2.707080e-02 -7.592121e-02
    concave.points_worst     0.0543397196 -5.805156e-01 -1.579736e-01 -1.881954e-01
    symmetry_worst           0.0022704534 -1.652872e-01  2.575060e-01  5.356021e-02
    fractal_dimension_worst  0.0174914413  1.135306e-01  6.393569e-02 -5.620311e-02
                                     PC21          PC22          PC23          PC24
    radius_mean              5.947478e-02  8.723634e-03  4.578474e-03  2.828948e-02
    texture_mean            -5.084866e-04 -3.255227e-04 -5.708037e-04  7.330599e-05
    perimeter_mean          -1.001505e-02 -3.179370e-03 -1.251498e-03 -3.584361e-03
    area_mean                6.721305e-05  8.610548e-05  8.951933e-06 -2.649592e-05
    smoothness_mean          5.058753e-02  1.238003e-01 -5.766782e-02 -6.849742e-01
    compactness_mean         7.864764e-01  3.075164e-01 -6.810842e-02  2.473666e-01
    concavity_mean          -2.072983e-01 -6.747485e-02 -9.754320e-02  2.212089e-01
    concave.points_mean      1.952959e-02  9.948599e-03  3.708224e-01 -4.614479e-01
    symmetry_mean           -1.597371e-01 -2.282847e-02  2.759788e-02  2.890964e-02
    fractal_dimension_mean   1.766806e-01 -2.045334e-01 -1.208614e-02 -1.345131e-02
    radius_se                1.134991e-02 -1.425059e-02 -1.660612e-02  8.006963e-03
    texture_se              -2.523595e-04 -1.326427e-03 -4.489263e-03  1.987856e-03
    perimeter_se            -4.162042e-03 -2.117436e-04 -1.258504e-03  4.173728e-04
    area_se                  1.508572e-04  4.803158e-05  1.361656e-04 -3.678671e-05
    smoothness_se           -6.610669e-02  1.436042e-02  1.185795e-01  1.169558e-01
    compactness_se          -4.079534e-02  5.318784e-02  8.024192e-01  9.209494e-02
    concavity_se            -1.515251e-01 -2.330959e-03 -3.202210e-01 -2.328608e-01
    concave.points_se       -2.366807e-02  2.060719e-02  3.658534e-02 -2.379827e-02
    symmetry_se              4.012054e-02  1.174161e-01  2.269266e-01  6.409925e-03
    fractal_dimension_se     2.340740e-02 -1.128898e-01  7.701398e-02 -1.792579e-04
    radius_worst            -6.140786e-03  6.813185e-03  1.972526e-03 -3.655973e-03
    texture_worst            6.803905e-04  3.140217e-04  5.940551e-04 -3.289168e-04
    perimeter_worst          1.230967e-03 -2.852616e-04  3.402238e-04  7.464980e-05
    area_worst              -2.078268e-05 -2.781147e-05 -2.294000e-05  1.523930e-05
    smoothness_worst        -3.714347e-01 -7.749287e-03  4.075676e-02  3.388454e-01
    compactness_worst       -1.759806e-01  4.026550e-02 -8.454220e-02 -4.713087e-02
    concavity_worst          9.481781e-02  3.330528e-02  6.526636e-02 -1.183037e-02
    concave.points_worst     1.977125e-02 -3.678803e-02 -8.917546e-02  1.035675e-01
    symmetry_worst           3.910326e-02 -1.975803e-02 -1.964275e-02 -5.079406e-03
    fractal_dimension_worst  2.518547e-01 -8.990174e-01  5.593325e-02 -3.032659e-02
                                     PC25          PC26          PC27          PC28
    radius_mean              3.596174e-03  1.603362e-03  2.793411e-03  3.258697e-03
    texture_mean             4.322899e-04  6.856373e-04  2.032864e-04  1.088125e-04
    perimeter_mean          -3.077639e-04 -1.339933e-04  1.484998e-04 -5.924815e-04
    area_mean               -1.830057e-05  6.117869e-06 -2.797560e-05  2.693348e-06
    smoothness_mean         -4.707640e-01  2.337396e-01 -4.236899e-02  4.431059e-02
    compactness_mean         1.129105e-01 -5.645086e-04 -4.477327e-02  1.084701e-01
    concavity_mean          -2.460838e-01  1.072980e-01 -2.872807e-02  7.898258e-03
    concave.points_mean      6.061248e-01 -2.342382e-01  2.514687e-02 -1.744532e-02
    symmetry_mean           -3.791179e-02 -9.107287e-02  1.735245e-02  1.307159e-03
    fractal_dimension_mean  -6.379570e-02 -2.708612e-02  3.362396e-01 -8.888146e-01
    radius_se               -5.488123e-03  1.028038e-02  3.541079e-03 -2.082148e-03
    texture_se               3.367862e-03  4.050659e-03  3.893252e-04  4.168511e-04
    perimeter_se             9.653585e-04  1.225107e-03  1.368689e-03  1.305351e-03
    area_se                  4.855352e-05 -9.146511e-05 -5.150759e-05 -4.737665e-05
    smoothness_se            1.911293e-02 -1.069826e-01 -3.233212e-01 -1.797287e-01
    compactness_se          -1.517767e-01  3.429208e-01  1.083050e-01  3.757304e-02
    concavity_se             2.041742e-01 -1.510343e-01  9.177394e-02  4.785044e-02
    concave.points_se       -5.129358e-03  3.960600e-03 -8.548021e-01 -3.073523e-01
    symmetry_se             -4.448771e-01 -8.308721e-01  3.629288e-02  5.575029e-02
    fractal_dimension_se    -2.909289e-02  1.336140e-02  2.002386e-02 -2.404734e-02
    radius_worst            -1.572758e-03 -1.132108e-03 -1.775042e-03 -8.985005e-04
    texture_worst           -5.103819e-04 -6.608441e-04 -1.502543e-04 -1.211596e-04
    perimeter_worst         -3.004662e-05 -1.446794e-04 -9.944514e-05 -3.924465e-05
    area_worst               6.323490e-06  9.138250e-06  1.327501e-05  7.827044e-06
    smoothness_worst         1.844408e-01 -7.597735e-02  5.989090e-02  1.637496e-02
    compactness_worst        9.051675e-04 -3.315124e-02  1.103355e-03 -2.534734e-02
    concavity_worst          2.492432e-02 -1.621593e-03 -6.002240e-03 -8.731441e-03
    concave.points_worst    -1.667993e-01  4.322535e-02  8.354805e-02  3.093446e-02
    symmetry_worst           6.175675e-02  1.193166e-01 -1.566744e-02 -6.960620e-03
    fractal_dimension_worst -4.437468e-02 -6.675161e-02 -1.158235e-01  2.444280e-01
                                     PC29          PC30
    radius_mean              5.128658e-04  6.484472e-04
    texture_mean             1.287025e-04  4.676646e-06
    perimeter_mean          -2.825475e-04 -1.532011e-04
    area_mean                1.303715e-05  1.786312e-06
    smoothness_mean         -9.439253e-02  2.955441e-03
    compactness_mean        -6.819167e-03  1.317348e-02
    concavity_mean           1.442891e-02 -4.013465e-03
    concave.points_mean      1.734812e-02  4.227247e-03
    symmetry_mean            8.829029e-03 -2.195424e-03
    fractal_dimension_mean   4.746863e-02 -6.137019e-02
    radius_se                3.632572e-03 -6.517784e-03
    texture_se               4.726588e-04 -8.771272e-05
    perimeter_se            -1.196578e-03  7.987044e-04
    area_se                  2.034233e-05  7.203444e-06
    smoothness_se           -9.012487e-01  2.314826e-03
    compactness_se           4.342916e-02 -9.555727e-02
    concavity_se            -4.960093e-02 -2.294488e-02
    concave.points_se        3.764810e-01 -2.549077e-03
    symmetry_se              9.783564e-02 -1.003537e-02
    fractal_dimension_se     7.753153e-03  9.867911e-01
    radius_worst            -5.154727e-05  4.511346e-04
    texture_worst           -1.078295e-04  1.351746e-06
    perimeter_worst          1.154439e-04 -6.581559e-05
    area_worst              -5.205802e-06 -2.328420e-07
    smoothness_worst         1.320924e-01  5.027923e-03
    compactness_worst       -8.298919e-05  9.248226e-03
    concavity_worst          1.089534e-03  4.929681e-03
    concave.points_worst    -4.799990e-02 -2.989375e-03
    symmetry_worst          -1.286404e-02  3.400037e-03
    fractal_dimension_worst -1.741742e-02 -1.108439e-01

``` r
#But we'll want to scale the data since the different columns of data have widely different ranges.
wisc.pr <- prcomp(wisc.data, scale = T, center = T)
summary(wisc.pr)
```

    Importance of components:
                              PC1    PC2     PC3     PC4     PC5     PC6     PC7
    Standard deviation     3.6444 2.3857 1.67867 1.40735 1.28403 1.09880 0.82172
    Proportion of Variance 0.4427 0.1897 0.09393 0.06602 0.05496 0.04025 0.02251
    Cumulative Proportion  0.4427 0.6324 0.72636 0.79239 0.84734 0.88759 0.91010
                               PC8    PC9    PC10   PC11    PC12    PC13    PC14
    Standard deviation     0.69037 0.6457 0.59219 0.5421 0.51104 0.49128 0.39624
    Proportion of Variance 0.01589 0.0139 0.01169 0.0098 0.00871 0.00805 0.00523
    Cumulative Proportion  0.92598 0.9399 0.95157 0.9614 0.97007 0.97812 0.98335
                              PC15    PC16    PC17    PC18    PC19    PC20   PC21
    Standard deviation     0.30681 0.28260 0.24372 0.22939 0.22244 0.17652 0.1731
    Proportion of Variance 0.00314 0.00266 0.00198 0.00175 0.00165 0.00104 0.0010
    Cumulative Proportion  0.98649 0.98915 0.99113 0.99288 0.99453 0.99557 0.9966
                              PC22    PC23   PC24    PC25    PC26    PC27    PC28
    Standard deviation     0.16565 0.15602 0.1344 0.12442 0.09043 0.08307 0.03987
    Proportion of Variance 0.00091 0.00081 0.0006 0.00052 0.00027 0.00023 0.00005
    Cumulative Proportion  0.99749 0.99830 0.9989 0.99942 0.99969 0.99992 0.99997
                              PC29    PC30
    Standard deviation     0.02736 0.01153
    Proportion of Variance 0.00002 0.00000
    Cumulative Proportion  1.00000 1.00000

> Q4. From your results, what proportion of the original variance is
> captured by the first principal component (PC1)?

PC1 makes up 44.27% of the variance

> Q5. How many principal components (PCs) are required to describe at
> least 70% of the original variance in the data?

Three PCs are required to cross the 70% threshold (PC3 cumulatively
accounts for 72.636%)

> Q6. How many principal components (PCs) are required to describe at
> least 90% of the original variance in the data?

Seven PCs are required to cross the 70% threshold (PC7 cumulatively
accounts for 91.010%)

## Visualizing and Interpreting the PCA

> Q7. What stands out to you about this plot? Is it easy or difficult to
> understand? Why?

``` r
biplot(wisc.pr)
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-9-1.png)

The graph of the PCA is incredibly bloated with text as each datum is
being represented by the patient ID string that identifies each row in
the data frame. Additionally, the column names are bloating the graph.

``` r
# Scatter plot observations by components 1 and 2
library(ggplot2)

# Plot PCA (PC1 versus PC2) in ggplot2
ggplot(wisc.pr$x) +
  aes(PC1, PC2, col=diagnosis) +
  geom_point()
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-10-1.png)

> Q8. Generate a similar plot for principal components 1 and 3. What do
> you notice about these plots?

``` r
# Scatter plot observations by components 1 and 2
ggplot(wisc.pr$x) +
  aes(PC1, PC3, col=diagnosis) +
  geom_point()
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-11-1.png)

Comparing the PC1 vs PC2 graph and the PC1 vs PC3 graph, the graph
containing PC3 shows a lot more overlap of datum between the malignant
and benign patients, meaning that the variation is not as tightly
clustered between diagnosis. PC1 vs PC2 better captures a separation of
malignant and benign

# Variance

We want to make a scree plot of the variance within the PCA plot.

``` r
# Variance can calculated as the standard deviation squared
# Calculate variance of each component
pr.var <- wisc.pr$sdev^2

# Show the first six PCs variation
head(pr.var)
```

    [1] 13.281608  5.691355  2.817949  1.980640  1.648731  1.207357

Calculate the variance explained by each principal component by dividing
by the total variance explained of all principal components

``` r
#Variance explained by each principal component: pve
pve <- pr.var / sum(pr.var)


#Plot variance explained for each principal component so we can find the "elbow"
plot(c(1,pve), xlab = "Principal Component", 
     ylab = "Proportion of Variance Explained", 
     ylim = c(0, 1), type = "o")
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-13-1.png)

``` r
#Or

#We could plot as a bar chart (y-axis driven by data instead of a scale of 1)
barplot(pve, ylab = "Percent of Variance Explained",
     names.arg=paste0("PC",1:length(pve)), las=2, axes = FALSE) +
axis(2, at=pve, labels=round(pve,2)*100 )
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-13-2.png)

                [,1]
     [1,]  0.7000044
     [2,]  1.9000250
     [3,]  3.1000530
     [4,]  4.3002300
     [5,]  5.5002726
     [6,]  6.7005160
     [7,]  7.9006018
     [8,]  9.1008114
     [9,] 10.3009146
    [10,] 11.5009991
    [11,] 12.7010386
    [12,] 13.9016493
    [13,] 15.1017540
    [14,] 16.3019800
    [15,] 17.5026621
    [16,] 18.7031378
    [17,] 19.9052337
    [18,] 21.1080452
    [19,] 22.3087054
    [20,] 23.5097972
    [21,] 24.7116898
    [22,] 25.9138965
    [23,] 27.1158872
    [24,] 28.3225073
    [25,] 29.5402452
    [26,] 30.7549577
    [27,] 31.9660213
    [28,] 33.1939316
    [29,] 34.4897118
    [30,] 35.9427203

> Q9. For the first principal component, what is the component of the
> loading vector (i.e. wisc.pr\$rotation\[,1\]) for the feature
> concave.points_mean? This tells us how much this original feature
> contributes to the first PC. Are there any features with larger
> contributions than this one?

``` r
ggplot(wisc.pr$rotation) +
  aes(x = PC1, 
      y = reorder(rownames(wisc.pr$rotation), PC1)) +
  geom_col()
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-14-1.png)

We look at rotation to see how much an observation contributes to the
PC.

There are no observations with larger contributions than
concave.points_mean

## Hierarchical Clustering

``` r
# Scale the wisc.data data using the "scale()" function
data.scaled <- scale(wisc.data)


# Calculate the Euclidean distance of the scaled data between all pairs of observations
data.dist <- dist(data.scaled)


# Now perform hierarchical clustering
wisc.hclust <- hclust(data.dist, method = "complete")
```

> Q10. Using the plot() and abline() functions, what is the height at
> which the clustering model has 4 clusters?

Now let’s visualize the clustering of the data

``` r
#Make the plot
plot(wisc.hclust)

#Set an abline to cut off 4 clusters
plot(wisc.hclust) +
abline(h = 19, col="red", lty=2)
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-16-1.png)

    integer(0)

## Combine PCA and Hierarchical clustering

``` r
# Now perform hierarchical clustering with different methods
# We want to cluster 90% of the data, and from a previous question, we know that PC7 has a cumulative >90% representation of the variance
d <- dist(wisc.pr$x[,1:7])

#Now let's cluster using the "ward.D2" method
wisc.pr.hclust <- hclust(d, method = "ward.D2")
plot(wisc.pr.hclust, labels = F)
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-17-1.png)

> Q13. How well does the newly created hclust model with two clusters
> separate out the two “M” and “B” diagnoses?

If we look at the graph, we can see that the data is clustered into two
large groups (likely Malignant and Benign)

``` r
# Now let's mess with cutree() function to forcefully cluster into two groups
grps <- cutree(wisc.pr.hclust, k=2)
table(grps)
```

    grps
      1   2 
    216 353 

``` r
#Let's remember our diagnosis vector
table(diagnosis)
```

    diagnosis
      B   M 
    357 212 

> Q14. How well do the hierarchical clustering models you created in the
> previous sections (i.e. without first doing PCA) do in terms of
> separating the diagnoses? Again, use the table() function to compare
> the output of each model (wisc.hclust.clusters and
> wisc.pr.hclust.clusters) with the vector containing the actual
> diagnoses.

We can get a “cross-table” by asking table to look at both vectors

``` r
# If we compare our forced cluster to the diagnosis, we'll see overlap in the two data sets
table(diagnosis, grps)
```

             grps
    diagnosis   1   2
            B  28 329
            M 188  24

We have some false positive. TP of Malignant: 188 FP of Malignant: 24

TN of Benign: 329 FN of Benign: 28

Sensitivity of Malignant (TP/(TP+FN)):

``` r
188/(188+28)
```

    [1] 0.8703704

Specificity of (TN/(TN+FP)):

``` r
329/(329+24)
```

    [1] 0.9320113

Let’s go back to the classic scatterplot to visualize our clustering

``` r
ggplot(wisc.pr$x) +
  aes(PC1, PC2) +
  geom_point(col=grps)
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-23-1.png)

It isn’t perfect. There’s some overlaps of the two clusters.

# Predict

``` r
#url <- "new_samples.csv"
url <- "https://tinyurl.com/new-samples-CSV"
new <- read.csv(url)
npc <- predict(wisc.pr, newdata=new)
npc
```

               PC1       PC2        PC3        PC4       PC5        PC6        PC7
    [1,]  2.576616 -3.135913  1.3990492 -0.7631950  2.781648 -0.8150185 -0.3959098
    [2,] -4.754928 -3.009033 -0.1660946 -0.6052952 -1.140698 -1.2189945  0.8193031
                PC8       PC9       PC10      PC11      PC12      PC13     PC14
    [1,] -0.2307350 0.1029569 -0.9272861 0.3411457  0.375921 0.1610764 1.187882
    [2,] -0.3307423 0.5281896 -0.4855301 0.7173233 -1.185917 0.5893856 0.303029
              PC15       PC16        PC17        PC18        PC19       PC20
    [1,] 0.3216974 -0.1743616 -0.07875393 -0.11207028 -0.08802955 -0.2495216
    [2,] 0.1299153  0.1448061 -0.40509706  0.06565549  0.25591230 -0.4289500
               PC21       PC22       PC23       PC24        PC25         PC26
    [1,]  0.1228233 0.09358453 0.08347651  0.1223396  0.02124121  0.078884581
    [2,] -0.1224776 0.01732146 0.06316631 -0.2338618 -0.20755948 -0.009833238
                 PC27        PC28         PC29         PC30
    [1,]  0.220199544 -0.02946023 -0.015620933  0.005269029
    [2,] -0.001134152  0.09638361  0.002795349 -0.019015820

``` r
plot(wisc.pr$x[,1:2], col=grps)
points(npc[,1], npc[,2], col="blue", pch=16, cex=3)
text(npc[,1], npc[,2], c(1,2), col="white")
```

![](Class_08_PCA_and_Clustering_files/figure-commonmark/unnamed-chunk-25-1.png)

> Q16. Which of these new patients should we prioritize for follow up
> based on your results?

We should prioritize Patient 2 since predictions place its FNA
measurements within the Malignant cluster.
