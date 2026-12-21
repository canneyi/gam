- `gam`: gamfit, defaults (smoothing chosen by REML/LAML), version 0.1.277
- `mgcv_gam`: mgcv `gam(method = "REML")`, version 1.9.4
- `mgcv_bam`: mgcv `bam(method = "fREML", discrete = TRUE)`, its mode for large data, version 1.9.4
- `pygam_grid`: pyGAM `gridsearch()`, its way of choosing the smoothing, version 0.12.0
- `pygam_fixed`: pyGAM `fit()`, which does not choose the smoothing (every penalty is 0.6), version 0.12.0
- Measured on AMD EPYC 7763 64-Core Processor, Linux, 4 threads, 2026-12-21.

## Where gam is slower

gam fits slower than the fastest other tool that chooses the smoothing in 21 of 33 cases.

| model | rows | gam, s | fastest other, s | tool | times slower |
|---|--:|--:|--:|---|--:|
| Poisson, 4 smooths | 100,000 | 20.4 | 0.672 | `mgcv_bam` | 30.4 |
| gamma, 4 smooths | 100,000 | 21.3 | 0.827 | `mgcv_bam` | 25.8 |
| negative binomial, 4 smooths | 100,000 | 54.6 | 2.75 | `mgcv_bam` | 19.9 |
| logistic, 4 smooths | 100,000 | 11.7 | 0.635 | `mgcv_bam` | 18.4 |
| tensor product | 100,000 | 2.17 | 0.142 | `mgcv_bam` | 15.3 |
| logistic, 4 smooths | 10,000 | 3.18 | 0.258 | `mgcv_bam` | 12.3 |
| 20 smooths | 100,000 | 33.7 | 2.78 | `mgcv_bam` | 12.1 |
| smooth per group | 100,000 | 2.95 | 0.246 | `mgcv_bam` | 12.0 |
| Poisson, 4 smooths | 10,000 | 2.79 | 0.267 | `mgcv_bam` | 10.4 |
| negative binomial, 4 smooths | 10,000 | 3.47 | 0.421 | `mgcv_bam` | 8.2 |
| gamma, 4 smooths | 10,000 | 1.78 | 0.296 | `mgcv_bam` | 6.0 |
| 4 smooths | 100,000 | 1.45 | 0.33 | `mgcv_bam` | 4.4 |
| tensor product | 1,000 | 0.149 | 0.046 | `mgcv_bam` | 3.2 |
| tensor product | 10,000 | 0.18 | 0.06 | `mgcv_bam` | 3.0 |
| 20 smooths | 10,000 | 4.11 | 2.02 | `mgcv_bam` | 2.0 |
| one smooth | 100,000 | 0.327 | 0.161 | `mgcv_bam` | 2.0 |
| Poisson, 4 smooths | 1,000 | 0.366 | 0.241 | `mgcv_bam` | 1.5 |
| smooth per group | 10,000 | 0.229 | 0.169 | `mgcv_bam` | 1.4 |
| gamma, 4 smooths | 1,000 | 0.319 | 0.25 | `mgcv_bam` | 1.3 |
| negative binomial, 4 smooths | 1,000 | 0.335 | 0.307 | `mgcv_bam` | 1.1 |
| logistic, 4 smooths | 1,000 | 0.242 | 0.234 | `mgcv_bam` | 1.0 |

## Fit time, seconds

| model | rows | `gam` | `mgcv_gam` | `mgcv_bam` | `pygam_grid` | `pygam_fixed` |
|---|--:|--:|--:|--:|--:|--:|
| one smooth | 1,000 | 0.0156 | 0.169 | 0.142 | 0.106 | **0.0107** |
| one smooth | 10,000 | 0.0552 | 0.35 | 0.095 | 0.495 | **0.0504** |
| one smooth | 100,000 | 0.327 | 5.67 | **0.161** | 3.48 | 0.312 |
| 4 smooths | 1,000 | 0.0654 | 2.6 | 0.217 | 0.346 | **0.0317** |
| 4 smooths | 10,000 | 0.19 | 5.92 | 0.232 | 1.67 | **0.17** |
| 4 smooths | 100,000 | 1.45 | 56.7 | **0.33** | 15.8 | 1.49 |
| 20 smooths | 1,000 | 0.466 | 60.6 | 2.98 | 3.98 | **0.382** |
| 20 smooths | 10,000 | 4.11 | 56.3 | 2.02 | 11.8 | **1.28** |
| 20 smooths | 100,000 | 33.7 | over 300 s | **2.78** | 100 | 11.5 |
| logistic, 4 smooths | 1,000 | 0.242 | 2.42 | 0.234 | 0.452 | **0.0508** |
| logistic, 4 smooths | 10,000 | 3.18 | 6.29 | **0.258** | 2 | 0.275 |
| logistic, 4 smooths | 100,000 | 11.7 | 61.7 | **0.635** | 20.6 | 3.14 |
| Poisson, 4 smooths | 1,000 | 0.366 | 2.32 | 0.241 | 0.444 | **0.0631** |
| Poisson, 4 smooths | 10,000 | 2.79 | 7.22 | **0.267** | 2.09 | 0.359 |
| Poisson, 4 smooths | 100,000 | 20.4 | 69.8 | **0.672** | 19.6 | 4.28 |
| gamma, 4 smooths | 1,000 | 0.319 | 4.69 | 0.25 | 0.574 | **0.0589** |
| gamma, 4 smooths | 10,000 | 1.78 | 13.1 | 0.296 | 2.27 | **0.242** |
| gamma, 4 smooths | 100,000 | 21.3 | 118 | **0.827** | 19.6 | 2.55 |
| negative binomial, 4 smooths | 1,000 | 0.335 | 4.61 | **0.307** |  |  |
| negative binomial, 4 smooths | 10,000 | 3.47 | 9.37 | **0.421** |  |  |
| negative binomial, 4 smooths | 100,000 | 54.6 | 79.8 | **2.75** |  |  |
| tensor product | 1,000 | 0.149 | 0.071 | 0.046 | 1.76 | **0.0415** |
| tensor product | 10,000 | 0.18 | 1.7 | **0.06** | 3.28 | 0.225 |
| tensor product | 100,000 | 2.17 | 16.5 | **0.142** | 20.3 | 1.81 |
| 2-D surface | 1,000 | **0.0601** | 0.216 | 0.158 |  |  |
| 2-D surface | 10,000 | **0.0976** | 2.15 | 0.529 |  |  |
| 2-D surface | 100,000 | **0.627** | 26.4 | 1.24 |  |  |
| random intercept | 1,000 | 0.456 | 16.7 | 1.88 | 3.07 | **0.162** |
| random intercept | 10,000 | 0.576 | 70.4 | 2.03 | 6.5 | **0.559** |
| random intercept | 100,000 | **1.76** | over 300 s | 2.39 | 40.5 | 3.83 |
| smooth per group | 1,000 | 0.0509 | 2.5 | 0.165 | 1.81 | **0.038** |
| smooth per group | 10,000 | 0.229 | 8.86 | **0.169** | 2.83 | 0.189 |
| smooth per group | 100,000 | 2.95 | 67.7 | **0.246** | 19.7 | 1.8 |

## Prediction time for as many new rows, seconds

| model | rows | `gam` | `mgcv_gam` | `mgcv_bam` | `pygam_grid` | `pygam_fixed` |
|---|--:|--:|--:|--:|--:|--:|
| one smooth | 1,000 | **0.00109** | 0.009 | 0.011 | 0.00161 | 0.00166 |
| one smooth | 10,000 | **0.00511** | 0.099 | 0.013 | 0.0146 | 0.0148 |
| one smooth | 100,000 | 0.0313 | 0.946 | **0.028** | 0.0988 | 0.0997 |
| 4 smooths | 1,000 | **0.00141** | 0.025 | 0.027 | 0.0054 | 0.00545 |
| 4 smooths | 10,000 | **0.00859** | 0.372 | 0.034 | 0.0388 | 0.0389 |
| 4 smooths | 100,000 | **0.0588** | 3.71 | 0.101 | 0.334 | 0.329 |
| 20 smooths | 1,000 | **0.00453** | 0.103 | 0.111 | 0.0242 | 0.0244 |
| 20 smooths | 10,000 | **0.0373** | 1.84 | 0.154 | 0.15 | 0.158 |
| 20 smooths | 100,000 | 0.886 | over 300 s | **0.567** | 1.47 | 1.48 |
| logistic, 4 smooths | 1,000 | **0.00327** | 0.026 | 0.027 | 0.00537 | 0.00547 |
| logistic, 4 smooths | 10,000 | **0.0244** | 0.372 | 0.034 | 0.0326 | 0.0389 |
| logistic, 4 smooths | 100,000 | 0.263 | 3.69 | **0.097** | 0.306 | 0.32 |
| Poisson, 4 smooths | 1,000 | **0.00204** | 0.026 | 0.026 | 0.00542 | 0.00536 |
| Poisson, 4 smooths | 10,000 | **0.0137** | 0.376 | 0.034 | 0.0333 | 0.039 |
| Poisson, 4 smooths | 100,000 | 0.169 | 3.7 | **0.095** | 0.316 | 0.326 |
| gamma, 4 smooths | 1,000 | **0.00226** | 0.025 | 0.027 | 0.00537 | 0.00545 |
| gamma, 4 smooths | 10,000 | **0.0136** | 0.373 | 0.034 | 0.0356 | 0.0334 |
| gamma, 4 smooths | 100,000 | 0.166 | 3.73 | **0.096** | 0.329 | 0.329 |
| negative binomial, 4 smooths | 1,000 | **0.00191** | 0.025 | 0.027 |  |  |
| negative binomial, 4 smooths | 10,000 | **0.0138** | 0.37 | 0.035 |  |  |
| negative binomial, 4 smooths | 100,000 | 0.168 | 3.66 | **0.094** |  |  |
| tensor product | 1,000 | **0.00207** | 0.005 | 0.007 | 0.00412 | 0.00379 |
| tensor product | 10,000 | **0.0103** | 0.018 | 0.011 | 0.0292 | 0.0332 |
| tensor product | 100,000 | 0.0702 | 0.167 | **0.044** | 0.223 | 0.224 |
| 2-D surface | 1,000 | **0.00192** | 0.018 | 0.022 |  |  |
| 2-D surface | 10,000 | **0.00756** | 0.284 | 0.298 |  |  |
| 2-D surface | 100,000 | **0.0858** | 2.81 | 0.764 |  |  |
| random intercept | 1,000 | 0.00454 | 0.013 | 0.013 | 0.00442 | **0.00399** |
| random intercept | 10,000 | **0.0113** | 0.124 | 0.016 | 0.0586 | 0.0527 |
| random intercept | 100,000 | 0.0909 | over 300 s | **0.05** | 0.292 | 0.262 |
| smooth per group | 1,000 | **0.00239** | 0.026 | 0.026 | 0.00422 | 0.00388 |
| smooth per group | 10,000 | **0.0204** | 0.38 | 0.029 | 0.0275 | 0.0233 |
| smooth per group | 100,000 | 0.121 | 3.81 | **0.064** | 0.219 | 0.222 |

## Peak memory of the process, MB

| model | rows | `gam` | `mgcv_gam` | `mgcv_bam` | `pygam_grid` | `pygam_fixed` |
|---|--:|--:|--:|--:|--:|--:|
| one smooth | 1,000 | **114** | 166 | 166 | 153 | 152 |
| one smooth | 10,000 | **123** | 216 | 169 | 167 | 167 |
| one smooth | 100,000 | 218 | 389 | **203** | 315 | 310 |
| 4 smooths | 1,000 | **121** | 190 | 168 | 158 | 156 |
| 4 smooths | 10,000 | **149** | 249 | 178 | 213 | 207 |
| 4 smooths | 100,000 | 501 | 743 | **209** | 709 | 708 |
| 20 smooths | 1,000 | **158** | 233 | 201 | 221 | 196 |
| 20 smooths | 10,000 | 407 | 487 | **199** | 490 | 431 |
| 20 smooths | 100,000 | 2012 | over 300 s | **274** | 2840 | 2805 |
| logistic, 4 smooths | 1,000 | **122** | 191 | 176 | 158 | 157 |
| logistic, 4 smooths | 10,000 | 259 | 249 | **190** | 219 | 214 |
| logistic, 4 smooths | 100,000 | 1275 | 703 | **241** | 726 | 721 |
| Poisson, 4 smooths | 1,000 | **129** | 190 | 176 | 158 | 156 |
| Poisson, 4 smooths | 10,000 | 246 | 249 | **191** | 219 | 217 |
| Poisson, 4 smooths | 100,000 | 1291 | 684 | **250** | 722 | 721 |
| gamma, 4 smooths | 1,000 | **123** | 194 | 181 | 159 | 156 |
| gamma, 4 smooths | 10,000 | **186** | 249 | 190 | 225 | 220 |
| gamma, 4 smooths | 100,000 | 1268 | 725 | **254** | 722 | 721 |
| negative binomial, 4 smooths | 1,000 | **122** | 191 | 190 |  |  |
| negative binomial, 4 smooths | 10,000 | 199 | 249 | **195** |  |  |
| negative binomial, 4 smooths | 100,000 | 1556 | 763 | **296** |  |  |
| tensor product | 1,000 | **120** | 171 | 159 | 161 | 160 |
| tensor product | 10,000 | **151** | 201 | 167 | 227 | 220 |
| tensor product | 100,000 | 758 | 521 | **197** | 817 | 808 |
| 2-D surface | 1,000 | **116** | 178 | 166 |  |  |
| 2-D surface | 10,000 | **128** | 231 | 240 |  |  |
| 2-D surface | 100,000 | **253** | 559 | 283 |  |  |
| random intercept | 1,000 | **153** | 216 | 198 | 179 | 169 |
| random intercept | 10,000 | **178** | 476 | 199 | 299 | 277 |
| random intercept | 100,000 | 495 | over 300 s | **206** | 1412 | 1388 |
| smooth per group | 1,000 | **118** | 190 | 166 | 161 | 160 |
| smooth per group | 10,000 | **157** | 223 | 175 | 227 | 220 |
| smooth per group | 100,000 | 545 | 694 | **207** | 817 | 808 |

## Error: RMSE to the true mean, as a share of its standard deviation (worst data set)

| model | rows | `gam` | `mgcv_gam` | `mgcv_bam` | `pygam_grid` | `pygam_fixed` |
|---|--:|--:|--:|--:|--:|--:|
| one smooth | 1,000 | 0.068 (0.094) | 0.074 (0.096) | 0.074 (0.096) | **0.053** (0.105) | 0.114 (0.132) |
| one smooth | 10,000 | 0.030 (0.031) | 0.029 (0.032) | 0.029 (0.032) | **0.027** (0.028) | 0.042 (0.045) |
| one smooth | 100,000 | 0.011 (0.011) | 0.010 (0.010) | 0.010 (0.010) | **0.008** (0.009) | 0.014 (0.014) |
| 4 smooths | 1,000 | **0.130** (0.146) | 0.133 (0.145) | 0.133 (0.145) | 0.164 (0.184) | 0.224 (0.229) |
| 4 smooths | 10,000 | **0.052** (0.059) | 0.058 (0.060) | 0.059 (0.060) | 0.068 (0.072) | 0.089 (0.090) |
| 4 smooths | 100,000 | **0.021** (0.022) | 0.035 (0.035) | 0.034 (0.035) | 0.023 (0.023) | 0.026 (0.027) |
| 20 smooths | 1,000 | **0.260** (0.288) | 0.277 (0.322) | 0.277 (0.322) | 0.319 (0.346) | 0.560 (0.582) |
| 20 smooths | 10,000 | **0.089** (0.090) | 0.091 (0.093) | 0.091 (0.094) | 0.114 (0.115) | 0.166 (0.170) |
| 20 smooths | 100,000 | **0.036** (0.037) | over 300 s | 0.044 (0.045) | 0.046 (0.047) | 0.061 (0.062) |
| logistic, 4 smooths | 1,000 | 0.249 (0.284) | **0.246** (0.293) | 0.246 (0.292) | 0.296 (0.318) | 0.391 (0.457) |
| logistic, 4 smooths | 10,000 | **0.112** (0.121) | 0.124 (0.127) | 0.124 (0.127) | 0.150 (0.150) | 0.175 (0.190) |
| logistic, 4 smooths | 100,000 | **0.034** (0.034) | 0.042 (0.043) | 0.042 (0.043) | 0.044 (0.046) | 0.056 (0.057) |
| Poisson, 4 smooths | 1,000 | **0.113** (0.118) | 0.126 (0.146) | 0.127 (0.145) | 0.159 (0.160) | 0.243 (0.270) |
| Poisson, 4 smooths | 10,000 | **0.054** (0.059) | 0.060 (0.060) | 0.060 (0.061) | 0.072 (0.072) | 0.084 (0.090) |
| Poisson, 4 smooths | 100,000 | **0.020** (0.022) | 0.033 (0.034) | 0.033 (0.033) | 0.022 (0.027) | 0.027 (0.029) |
| gamma, 4 smooths | 1,000 | **0.113** (0.124) | 0.119 (0.134) | 0.120 (0.134) | 0.186 (0.186) | 0.198 (0.256) |
| gamma, 4 smooths | 10,000 | **0.050** (0.057) | 0.054 (0.057) | 0.056 (0.058) | 0.070 (0.073) | 0.070 (0.087) |
| gamma, 4 smooths | 100,000 | **0.017** (0.019) | 0.036 (0.037) | 0.036 (0.037) | 0.020 (0.021) | 0.024 (0.025) |
| negative binomial, 4 smooths | 1,000 | **0.182** (0.216) | 0.189 (0.228) | 0.188 (0.229) |  |  |
| negative binomial, 4 smooths | 10,000 | 0.073 (0.077) | **0.072** (0.074) | 0.072 (0.075) |  |  |
| negative binomial, 4 smooths | 100,000 | **0.029** (0.032) | 0.041 (0.044) | 0.041 (0.044) |  |  |
| tensor product | 1,000 | 0.176 (0.183) | 0.153 (0.174) | 0.153 (0.174) | 0.148 (0.185) | **0.147** (0.183) |
| tensor product | 10,000 | 0.061 (0.073) | 0.066 (0.068) | 0.065 (0.068) | **0.058** (0.069) | 0.062 (0.068) |
| tensor product | 100,000 | 0.025 (0.025) | 0.044 (0.045) | 0.044 (0.045) | **0.019** (0.023) | 0.023 (0.025) |
| 2-D surface | 1,000 | 0.152 (0.180) | **0.146** (0.188) | 0.146 (0.188) |  |  |
| 2-D surface | 10,000 | 0.066 (0.070) | **0.062** (0.065) | 0.062 (0.065) |  |  |
| 2-D surface | 100,000 | **0.022** (0.025) | 0.028 (0.029) | 0.030 (0.031) |  |  |
| random intercept | 1,000 | 0.309 (0.310) | **0.308** (0.311) | 0.308 (0.311) | 0.363 (0.372) | 0.362 (0.384) |
| random intercept | 10,000 | 0.126 (0.134) | **0.125** (0.134) | 0.125 (0.134) | 0.128 (0.136) | 0.132 (0.141) |
| random intercept | 100,000 | 0.041 (0.041) | over 300 s | **0.041** (0.041) | 0.041 (0.041) | 0.041 (0.042) |
| smooth per group | 1,000 | **0.173** (0.193) | 0.182 (0.190) | 0.182 (0.190) | 0.234 (0.245) | 0.284 (0.293) |
| smooth per group | 10,000 | **0.053** (0.066) | 0.057 (0.072) | 0.058 (0.072) | 0.068 (0.083) | 0.085 (0.092) |
| smooth per group | 100,000 | **0.023** (0.023) | 0.036 (0.037) | 0.036 (0.036) | 0.028 (0.029) | 0.042 (0.043) |

## Fits that did not finish

- `mgcv_gam`, 20 smooths, 100,000 rows, seed 0: over 300 s
- `mgcv_gam`, 20 smooths, 100,000 rows, seed 1: not run, over 300 s at 100,000 rows
- `mgcv_gam`, 20 smooths, 100,000 rows, seed 2: not run, over 300 s at 100,000 rows
- `mgcv_gam`, random intercept, 100,000 rows, seed 0: over 300 s
- `mgcv_gam`, random intercept, 100,000 rows, seed 1: not run, over 300 s at 100,000 rows
- `mgcv_gam`, random intercept, 100,000 rows, seed 2: not run, over 300 s at 100,000 rows
- `gam`: gamfit, defaults (smoothing chosen by REML/LAML), version 0.1.277
- `mgcv_gam`: mgcv `gam(method = "REML")`, version 1.9.4
- Measured on AMD EPYC 7763 64-Core Processor, Linux, 4 threads, 2026-12-21.

## Hard models: Where gam is slower

gam fits slower than the fastest other tool that chooses the smoothing in 11 of 65 cases.

| model | rows | gam, s | fastest other, s | tool | times slower |
|---|--:|--:|--:|---|--:|
| clusters, 4-D matern k=12, 4,800 rows | 4,800 | no fit | 2.41 | `mgcv_gam` |  |
| by population, 16-D matern k=12, 768 rows | 768 | no fit | 0.816 | `mgcv_gam` |  |
| by population, 16-D matern k=6, 768 rows | 768 | 3.57 | 0.819 | `mgcv_gam` | 4.4 |
| by population, 16-D matern k=24, 768 rows | 768 | 3.39 | 0.836 | `mgcv_gam` | 4.1 |
| one region, 16-D duchon k=4, 16 rows | 16 | 0.178 | 0.048 | `mgcv_gam` | 3.7 |
| by longitude, 6-D matern k=24, 768 rows | 768 | 1.88 | 0.559 | `mgcv_gam` | 3.4 |
| by longitude, 6-D matern k=12, 768 rows | 768 | 1.35 | 0.541 | `mgcv_gam` | 2.5 |
| by latitude, 6-D matern k=24, 768 rows | 768 | 1.4 | 0.589 | `mgcv_gam` | 2.4 |
| by latitude, 6-D matern k=12, 768 rows | 768 | 0.954 | 0.568 | `mgcv_gam` | 1.7 |
| clusters, 4-D matern k=24, 4,800 rows | 4,800 | 4.71 | 3.51 | `mgcv_gam` | 1.3 |
| clusters, 4-D thin plate k=24, 4,800 rows | 4,800 | 2.72 | 2.61 | `mgcv_gam` | 1.0 |

## Hard models: Fit time, seconds

| model | rows | `gam` | `mgcv_gam` |
|---|--:|--:|--:|
| demand, 5 days | 48 | **0.0284** | 2.35 |
| demand, 31 days | 360 | **0.0285** | 1.69 |
| disease, 16-D thin plate k=24, 3,200 rows | 3,200 | **0.198** |  |
| disease, 16-D duchon k=24, 3,200 rows | 3,200 | **0.175** | 4.54 |
| disease, 16-D matern k=24, 3,200 rows | 3,200 | **4.11** | 4.32 |
| one region, 16-D thin plate k=6, 4,800 rows | 4,800 | **0.136** |  |
| one region, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.155** |  |
| one region, 16-D thin plate k=24, 4,800 rows | 4,800 | **0.742** |  |
| one region, 16-D duchon k=6, 4,800 rows | 4,800 | **0.138** | 4.87 |
| one region, 16-D duchon k=12, 4,800 rows | 4,800 | **0.163** | 4.91 |
| one region, 16-D duchon k=6, 48 rows | 48 | **0.0198** | 0.073 |
| one region, 16-D duchon k=6, 96 rows | 96 | **0.0225** | 0.171 |
| one region, 16-D duchon k=6, 480 rows | 480 | **0.0541** | 0.499 |
| one region, 16-D duchon k=4, 9 rows | 9 | **0.111** | 0.877 |
| one region, 16-D duchon k=4, 16 rows | 16 | 0.178 | **0.048** |
| one region, 16-D duchon k=4, 48 rows | 48 | **0.0164** | 0.043 |
| one region, 16-D duchon k=24, 4,800 rows | 4,800 | **0.887** | 6.16 |
| one region, 16-D matern k=6, 4,800 rows | 4,800 | **0.832** | 5.58 |
| one region, 16-D matern k=12, 4,800 rows | 4,800 | **1.17** | 5.62 |
| one region, 16-D matern k=24, 4,800 rows | 4,800 | **2.82** | 5.66 |
| one region, 3-D thin plate k=6, 4,800 rows | 4,800 | **0.175** | 0.547 |
| one region, 3-D thin plate k=12, 4,800 rows | 4,800 | **0.512** | 0.575 |
| one region, 3-D thin plate k=24, 4,800 rows | 4,800 | **1.26** | 3.35 |
| one region, 3-D duchon k=6, 4,800 rows | 4,800 | **0.113** | 2.41 |
| one region, 3-D duchon k=12, 4,800 rows | 4,800 | **0.45** | 2.69 |
| one region, 3-D duchon k=24, 4,800 rows | 4,800 | **1.21** | 3.16 |
| one region, 3-D matern k=6, 4,800 rows | 4,800 | **0.921** | 2.29 |
| one region, 3-D matern k=12, 4,800 rows | 4,800 | **1.45** | 2.39 |
| one region, 3-D matern k=24, 4,800 rows | 4,800 | **2.56** | 2.88 |
| clusters, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.16** |  |
| clusters, 16-D duchon k=12, 4,800 rows | 4,800 | **0.169** | 4.88 |
| clusters, 16-D matern k=12, 4,800 rows | 4,800 | **1.67** | 5.53 |
| clusters, 4-D thin plate k=6, 4,800 rows | 4,800 | **0.187** | 0.663 |
| clusters, 4-D thin plate k=12, 4,800 rows | 4,800 | **0.188** | 0.904 |
| clusters, 4-D thin plate k=24, 4,800 rows | 4,800 | 2.72 | **2.61** |
| clusters, 4-D duchon k=6, 4,800 rows | 4,800 | **0.119** | 2.62 |
| clusters, 4-D duchon k=12, 4,800 rows | 4,800 | **0.147** | 2.63 |
| clusters, 4-D duchon k=24, 4,800 rows | 4,800 | **1.03** | 3.64 |
| clusters, 4-D matern k=6, 4,800 rows | 4,800 | **1.59** | 2.38 |
| clusters, 4-D matern k=12, 4,800 rows | 4,800 | failed | **2.41** |
| clusters, 4-D matern k=24, 4,800 rows | 4,800 | 4.71 | **3.51** |
| by population, 16-D thin plate k=6, 768 rows | 768 | **0.0362** |  |
| by population, 16-D thin plate k=12, 768 rows | 768 | **0.0391** |  |
| by population, 16-D thin plate k=24, 768 rows | 768 | **0.237** |  |
| by population, 16-D duchon k=6, 768 rows | 768 | **0.0329** | 0.81 |
| by population, 16-D duchon k=12, 768 rows | 768 | **0.0389** | 0.793 |
| by population, 16-D duchon k=24, 768 rows | 768 | **0.746** | 0.903 |
| by population, 16-D matern k=6, 768 rows | 768 | 3.57 | **0.819** |
| by population, 16-D matern k=12, 768 rows | 768 | failed | **0.816** |
| by population, 16-D matern k=24, 768 rows | 768 | 3.39 | **0.836** |
| by population, 16-D duchon k=50, 768 rows | 768 | **2.46** | 2.61 |
| by population, 16-D duchon k=50, marginal slope, one range per axis, 768 rows | 768 | **0.799** |  |
| by latitude, 6-D thin plate k=6, 768 rows | 768 | **0.0362** | 0.882 |
| by latitude, 6-D thin plate k=12, 768 rows | 768 | **0.107** | 0.762 |
| by latitude, 6-D thin plate k=24, 768 rows | 768 | **0.243** | 0.717 |
| by latitude, 6-D duchon k=6, 768 rows | 768 | **0.0294** | 0.583 |
| by latitude, 6-D duchon k=12, 768 rows | 768 | **0.037** | 0.588 |
| by latitude, 6-D duchon k=24, 768 rows | 768 | **0.0571** | 0.657 |
| by latitude, 6-D matern k=6, 768 rows | 768 | **0.427** | 0.566 |
| by latitude, 6-D matern k=12, 768 rows | 768 | 0.954 | **0.568** |
| by latitude, 6-D matern k=24, 768 rows | 768 | 1.4 | **0.589** |
| by longitude, 6-D thin plate k=6, 768 rows | 768 | **0.0376** | 1.53 |
| by longitude, 6-D thin plate k=12, 768 rows | 768 | **0.162** | 1.64 |
| by longitude, 6-D thin plate k=24, 768 rows | 768 | **0.289** | 1.51 |
| by longitude, 6-D duchon k=6, 768 rows | 768 | **0.0322** | 0.548 |
| by longitude, 6-D duchon k=12, 768 rows | 768 | **0.128** | 0.533 |
| by longitude, 6-D duchon k=24, 768 rows | 768 | **0.275** | 0.546 |
| by longitude, 6-D matern k=6, 768 rows | 768 | **0.257** | 0.534 |
| by longitude, 6-D matern k=12, 768 rows | 768 | 1.35 | **0.541** |
| by longitude, 6-D matern k=24, 768 rows | 768 | 1.88 | **0.559** |
| fractional, 1-D matern k=24, 409 rows | 409 | **0.0989** | 0.233 |
| random walk, 1-D matern k=24, 409 rows | 409 | **0.0875** | 0.193 |
| sine, 1-D matern k=24, 409 rows | 409 | **0.0899** | 0.222 |
| cliff, 16-D matern k=16, 4,800 rows | 4,800 | **1.52** | 5.69 |
| one region, 16-D thin plate k=12, flexible(probit), 4,800 rows | 4,800 | **6.07** |  |
| one region, 16-D thin plate k=24, flexible(probit), 4,800 rows | 4,800 | **7.71** |  |
| by latitude, 6-D thin plate k=24, flexible(probit), 768 rows | 768 | **0.639** |  |
| one region, 16-D thin plate k=6, flexible(probit), 4,800 rows | 4,800 | **6.5** |  |
| by population, 16-D thin plate k=24, flexible(probit), 768 rows | 768 | **1.18** |  |
| by population, 16-D thin plate k=6, flexible(probit), 768 rows | 768 | **1.67** |  |
| by latitude, 6-D duchon k=12, flexible(probit), 768 rows | 768 | **2.35** |  |
| by latitude, 6-D duchon k=24, flexible(probit), 768 rows | 768 | **2.48** |  |
| by latitude, 6-D duchon k=6, flexible(probit), 768 rows | 768 | **2.19** |  |
| by latitude, 6-D thin plate k=6, flexible(probit), 768 rows | 768 | **2.29** |  |
| by population, 16-D thin plate k=12, flexible(probit), 768 rows | 768 | **0.672** |  |
| one region, 3-D matern k=12, marginal slope, 4,800 rows | 4,800 | **21.8** |  |
| by longitude, 6-D matern k=12, marginal slope, 768 rows | 768 | **4.49** |  |
| by population, 16-D matern k=12, marginal slope, 768 rows | 768 | failed |  |
| by population, 16-D matern k=24, marginal slope, 768 rows | 768 | over 120 s |  |
| five groups, 7-D default duchon k=9, marginal slope, pooled score law, 20,000 rows | 20,000 | **3.95** |  |

## Hard models: Prediction time for as many new rows, seconds

| model | rows | `gam` | `mgcv_gam` |
|---|--:|--:|--:|
| demand, 5 days | 48 | **0.000968** | 0.008 |
| demand, 31 days | 360 | **0.00117** | 0.009 |
| disease, 16-D thin plate k=24, 3,200 rows | 3,200 | **0.0112** |  |
| disease, 16-D duchon k=24, 3,200 rows | 3,200 | **0.0124** | 1.86 |
| disease, 16-D matern k=24, 3,200 rows | 3,200 | **0.00751** | 1.89 |
| one region, 16-D thin plate k=6, 4,800 rows | 4,800 | **0.00846** |  |
| one region, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.00906** |  |
| one region, 16-D thin plate k=24, 4,800 rows | 4,800 | **0.0135** |  |
| one region, 16-D duchon k=6, 4,800 rows | 4,800 | **0.0158** | 2.91 |
| one region, 16-D duchon k=12, 4,800 rows | 4,800 | **0.0166** | 2.81 |
| one region, 16-D duchon k=6, 48 rows | 48 | **0.00163** | 0.008 |
| one region, 16-D duchon k=6, 96 rows | 96 | **0.00184** | 0.009 |
| one region, 16-D duchon k=6, 480 rows | 480 | **0.00263** | 0.07 |
| one region, 16-D duchon k=4, 9 rows | 9 | **0.00157** | 0.008 |
| one region, 16-D duchon k=4, 16 rows | 16 | **0.00162** | 0.007 |
| one region, 16-D duchon k=4, 48 rows | 48 | **0.00175** | 0.009 |
| one region, 16-D duchon k=24, 4,800 rows | 4,800 | **0.018** | 2.84 |
| one region, 16-D matern k=6, 4,800 rows | 4,800 | **0.00756** | 2.83 |
| one region, 16-D matern k=12, 4,800 rows | 4,800 | **0.00866** | 2.85 |
| one region, 16-D matern k=24, 4,800 rows | 4,800 | **0.00957** | 2.83 |
| one region, 3-D thin plate k=6, 4,800 rows | 4,800 | **0.00663** | 0.062 |
| one region, 3-D thin plate k=12, 4,800 rows | 4,800 | **0.00753** | 0.059 |
| one region, 3-D thin plate k=24, 4,800 rows | 4,800 | **0.00908** | 0.076 |
| one region, 3-D duchon k=6, 4,800 rows | 4,800 | **0.00851** | 0.931 |
| one region, 3-D duchon k=12, 4,800 rows | 4,800 | **0.0094** | 0.838 |
| one region, 3-D duchon k=24, 4,800 rows | 4,800 | **0.0112** | 1 |
| one region, 3-D matern k=6, 4,800 rows | 4,800 | **0.00662** | 0.856 |
| one region, 3-D matern k=12, 4,800 rows | 4,800 | **0.00707** | 0.858 |
| one region, 3-D matern k=24, 4,800 rows | 4,800 | **0.00898** | 0.934 |
| clusters, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.00959** |  |
| clusters, 16-D duchon k=12, 4,800 rows | 4,800 | **0.0155** | 2.81 |
| clusters, 16-D matern k=12, 4,800 rows | 4,800 | **0.00858** | 2.71 |
| clusters, 4-D thin plate k=6, 4,800 rows | 4,800 | **0.00646** | 0.132 |
| clusters, 4-D thin plate k=12, 4,800 rows | 4,800 | **0.00758** | 0.135 |
| clusters, 4-D thin plate k=24, 4,800 rows | 4,800 | **0.00995** | 0.149 |
| clusters, 4-D duchon k=6, 4,800 rows | 4,800 | **0.00879** | 1.24 |
| clusters, 4-D duchon k=12, 4,800 rows | 4,800 | **0.00949** | 0.92 |
| clusters, 4-D duchon k=24, 4,800 rows | 4,800 | **0.0106** | 1.02 |
| clusters, 4-D matern k=6, 4,800 rows | 4,800 | **0.00621** | 1.08 |
| clusters, 4-D matern k=12, 4,800 rows | 4,800 | failed | **1.02** |
| clusters, 4-D matern k=24, 4,800 rows | 4,800 | **0.00907** | 1.04 |
| by population, 16-D thin plate k=6, 768 rows | 768 | **0.00283** |  |
| by population, 16-D thin plate k=12, 768 rows | 768 | **0.00275** |  |
| by population, 16-D thin plate k=24, 768 rows | 768 | **0.00358** |  |
| by population, 16-D duchon k=6, 768 rows | 768 | **0.00368** | 0.17 |
| by population, 16-D duchon k=12, 768 rows | 768 | **0.00406** | 0.17 |
| by population, 16-D duchon k=24, 768 rows | 768 | **0.00558** | 0.159 |
| by population, 16-D matern k=6, 768 rows | 768 | **0.00279** | 0.159 |
| by population, 16-D matern k=12, 768 rows | 768 | failed | **0.158** |
| by population, 16-D matern k=24, 768 rows | 768 | **0.00328** | 0.158 |
| by population, 16-D duchon k=50, 768 rows | 768 | **0.00569** | 0.157 |
| by population, 16-D duchon k=50, marginal slope, one range per axis, 768 rows | 768 | **0.0133** |  |
| by latitude, 6-D thin plate k=6, 768 rows | 768 | **0.00193** | 0.025 |
| by latitude, 6-D thin plate k=12, 768 rows | 768 | **0.00229** | 0.026 |
| by latitude, 6-D thin plate k=24, 768 rows | 768 | **0.00257** | 0.026 |
| by latitude, 6-D duchon k=6, 768 rows | 768 | **0.00215** | 0.056 |
| by latitude, 6-D duchon k=12, 768 rows | 768 | **0.0022** | 0.056 |
| by latitude, 6-D duchon k=24, 768 rows | 768 | **0.0027** | 0.061 |
| by latitude, 6-D matern k=6, 768 rows | 768 | **0.00166** | 0.055 |
| by latitude, 6-D matern k=12, 768 rows | 768 | **0.00189** | 0.056 |
| by latitude, 6-D matern k=24, 768 rows | 768 | **0.00229** | 0.058 |
| by longitude, 6-D thin plate k=6, 768 rows | 768 | **0.00207** | 0.024 |
| by longitude, 6-D thin plate k=12, 768 rows | 768 | **0.00276** | 0.026 |
| by longitude, 6-D thin plate k=24, 768 rows | 768 | **0.00289** | 0.025 |
| by longitude, 6-D duchon k=6, 768 rows | 768 | **0.00248** | 0.057 |
| by longitude, 6-D duchon k=12, 768 rows | 768 | **0.00258** | 0.059 |
| by longitude, 6-D duchon k=24, 768 rows | 768 | **0.00289** | 0.06 |
| by longitude, 6-D matern k=6, 768 rows | 768 | **0.0021** | 0.083 |
| by longitude, 6-D matern k=12, 768 rows | 768 | **0.00219** | 0.084 |
| by longitude, 6-D matern k=24, 768 rows | 768 | **0.00238** | 0.058 |
| fractional, 1-D matern k=24, 409 rows | 409 | **0.00118** | 0.013 |
| random walk, 1-D matern k=24, 409 rows | 409 | **0.00108** | 0.013 |
| sine, 1-D matern k=24, 409 rows | 409 | **0.000976** | 0.013 |
| cliff, 16-D matern k=16, 4,800 rows | 4,800 | **0.00814** | 2.79 |
| one region, 16-D thin plate k=12, flexible(probit), 4,800 rows | 4,800 | **0.723** |  |
| one region, 16-D thin plate k=24, flexible(probit), 4,800 rows | 4,800 | **1.02** |  |
| by latitude, 6-D thin plate k=24, flexible(probit), 768 rows | 768 | **0.0567** |  |
| one region, 16-D thin plate k=6, flexible(probit), 4,800 rows | 4,800 | **0.418** |  |
| by population, 16-D thin plate k=24, flexible(probit), 768 rows | 768 | **0.00477** |  |
| by population, 16-D thin plate k=6, flexible(probit), 768 rows | 768 | **0.0562** |  |
| by latitude, 6-D duchon k=12, flexible(probit), 768 rows | 768 | **0.134** |  |
| by latitude, 6-D duchon k=24, flexible(probit), 768 rows | 768 | **0.132** |  |
| by latitude, 6-D duchon k=6, flexible(probit), 768 rows | 768 | **0.0998** |  |
| by latitude, 6-D thin plate k=6, flexible(probit), 768 rows | 768 | **0.242** |  |
| by population, 16-D thin plate k=12, flexible(probit), 768 rows | 768 | **0.0569** |  |
| one region, 3-D matern k=12, marginal slope, 4,800 rows | 4,800 | **1.71** |  |
| by longitude, 6-D matern k=12, marginal slope, 768 rows | 768 | **1.25** |  |
| by population, 16-D matern k=12, marginal slope, 768 rows | 768 | failed |  |
| by population, 16-D matern k=24, marginal slope, 768 rows | 768 | over 120 s |  |
| five groups, 7-D default duchon k=9, marginal slope, pooled score law, 20,000 rows | 20,000 | **0.804** |  |

## Hard models: Peak memory of the process, MB

| model | rows | `gam` | `mgcv_gam` |
|---|--:|--:|--:|
| demand, 5 days | 48 | **114** | 162 |
| demand, 31 days | 360 | **115** | 171 |
| disease, 16-D thin plate k=24, 3,200 rows | 3,200 | **125** |  |
| disease, 16-D duchon k=24, 3,200 rows | 3,200 | **125** | 1642 |
| disease, 16-D matern k=24, 3,200 rows | 3,200 | **128** | 1503 |
| one region, 16-D thin plate k=6, 4,800 rows | 4,800 | **121** |  |
| one region, 16-D thin plate k=12, 4,800 rows | 4,800 | **121** |  |
| one region, 16-D thin plate k=24, 4,800 rows | 4,800 | **133** |  |
| one region, 16-D duchon k=6, 4,800 rows | 4,800 | **124** | 1576 |
| one region, 16-D duchon k=12, 4,800 rows | 4,800 | **125** | 1576 |
| one region, 16-D duchon k=6, 48 rows | 48 | **113** | 154 |
| one region, 16-D duchon k=6, 96 rows | 96 | **112** | 159 |
| one region, 16-D duchon k=6, 480 rows | 480 | **114** | 225 |
| one region, 16-D duchon k=4, 9 rows | 9 | **112** | 220 |
| one region, 16-D duchon k=4, 16 rows | 16 | **112** | 152 |
| one region, 16-D duchon k=4, 48 rows | 48 | **112** | 154 |
| one region, 16-D duchon k=24, 4,800 rows | 4,800 | **136** | 1576 |
| one region, 16-D matern k=6, 4,800 rows | 4,800 | **122** | 1637 |
| one region, 16-D matern k=12, 4,800 rows | 4,800 | **125** | 1637 |
| one region, 16-D matern k=24, 4,800 rows | 4,800 | **140** | 1637 |
| one region, 3-D thin plate k=6, 4,800 rows | 4,800 | **117** | 216 |
| one region, 3-D thin plate k=12, 4,800 rows | 4,800 | **121** | 216 |
| one region, 3-D thin plate k=24, 4,800 rows | 4,800 | **132** | 220 |
| one region, 3-D duchon k=6, 4,800 rows | 4,800 | **119** | 553 |
| one region, 3-D duchon k=12, 4,800 rows | 4,800 | **121** | 584 |
| one region, 3-D duchon k=24, 4,800 rows | 4,800 | **129** | 570 |
| one region, 3-D matern k=6, 4,800 rows | 4,800 | **120** | 583 |
| one region, 3-D matern k=12, 4,800 rows | 4,800 | **123** | 583 |
| one region, 3-D matern k=24, 4,800 rows | 4,800 | **136** | 584 |
| clusters, 16-D thin plate k=12, 4,800 rows | 4,800 | **123** |  |
| clusters, 16-D duchon k=12, 4,800 rows | 4,800 | **124** | 1576 |
| clusters, 16-D matern k=12, 4,800 rows | 4,800 | **125** | 1637 |
| clusters, 4-D thin plate k=6, 4,800 rows | 4,800 | **116** | 219 |
| clusters, 4-D thin plate k=12, 4,800 rows | 4,800 | **118** | 219 |
| clusters, 4-D thin plate k=24, 4,800 rows | 4,800 | **133** | 222 |
| clusters, 4-D duchon k=6, 4,800 rows | 4,800 | **119** | 631 |
| clusters, 4-D duchon k=12, 4,800 rows | 4,800 | **121** | 631 |
| clusters, 4-D duchon k=24, 4,800 rows | 4,800 | **132** | 663 |
| clusters, 4-D matern k=6, 4,800 rows | 4,800 | **119** | 630 |
| clusters, 4-D matern k=12, 4,800 rows | 4,800 | failed | **631** |
| clusters, 4-D matern k=24, 4,800 rows | 4,800 | **137** | 646 |
| by population, 16-D thin plate k=6, 768 rows | 768 | **114** |  |
| by population, 16-D thin plate k=12, 768 rows | 768 | **115** |  |
| by population, 16-D thin plate k=24, 768 rows | 768 | **120** |  |
| by population, 16-D duchon k=6, 768 rows | 768 | **115** | 341 |
| by population, 16-D duchon k=12, 768 rows | 768 | **116** | 341 |
| by population, 16-D duchon k=24, 768 rows | 768 | **121** | 358 |
| by population, 16-D matern k=6, 768 rows | 768 | **116** | 350 |
| by population, 16-D matern k=12, 768 rows | 768 | failed | **350** |
| by population, 16-D matern k=24, 768 rows | 768 | **122** | 352 |
| by population, 16-D duchon k=50, 768 rows | 768 | **125** | 391 |
| by population, 16-D duchon k=50, marginal slope, one range per axis, 768 rows | 768 | **139** |  |
| by latitude, 6-D thin plate k=6, 768 rows | 768 | **114** | 192 |
| by latitude, 6-D thin plate k=12, 768 rows | 768 | **116** | 191 |
| by latitude, 6-D thin plate k=24, 768 rows | 768 | **120** | 192 |
| by latitude, 6-D duchon k=6, 768 rows | 768 | **114** | 244 |
| by latitude, 6-D duchon k=12, 768 rows | 768 | **115** | 253 |
| by latitude, 6-D duchon k=24, 768 rows | 768 | **120** | 262 |
| by latitude, 6-D matern k=6, 768 rows | 768 | **115** | 270 |
| by latitude, 6-D matern k=12, 768 rows | 768 | **116** | 270 |
| by latitude, 6-D matern k=24, 768 rows | 768 | **122** | 270 |
| by longitude, 6-D thin plate k=6, 768 rows | 768 | **114** | 192 |
| by longitude, 6-D thin plate k=12, 768 rows | 768 | **115** | 192 |
| by longitude, 6-D thin plate k=24, 768 rows | 768 | **120** | 192 |
| by longitude, 6-D duchon k=6, 768 rows | 768 | **114** | 246 |
| by longitude, 6-D duchon k=12, 768 rows | 768 | **115** | 242 |
| by longitude, 6-D duchon k=24, 768 rows | 768 | **120** | 243 |
| by longitude, 6-D matern k=6, 768 rows | 768 | **115** | 270 |
| by longitude, 6-D matern k=12, 768 rows | 768 | **115** | 270 |
| by longitude, 6-D matern k=24, 768 rows | 768 | **122** | 270 |
| fractional, 1-D matern k=24, 409 rows | 409 | **115** | 190 |
| random walk, 1-D matern k=24, 409 rows | 409 | **115** | 190 |
| sine, 1-D matern k=24, 409 rows | 409 | **116** | 190 |
| cliff, 16-D matern k=16, 4,800 rows | 4,800 | **129** | 1637 |
| one region, 16-D thin plate k=12, flexible(probit), 4,800 rows | 4,800 | **135** |  |
| one region, 16-D thin plate k=24, flexible(probit), 4,800 rows | 4,800 | **152** |  |
| by latitude, 6-D thin plate k=24, flexible(probit), 768 rows | 768 | **125** |  |
| one region, 16-D thin plate k=6, flexible(probit), 4,800 rows | 4,800 | **142** |  |
| by population, 16-D thin plate k=24, flexible(probit), 768 rows | 768 | **122** |  |
| by population, 16-D thin plate k=6, flexible(probit), 768 rows | 768 | **122** |  |
| by latitude, 6-D duchon k=12, flexible(probit), 768 rows | 768 | **122** |  |
| by latitude, 6-D duchon k=24, flexible(probit), 768 rows | 768 | **125** |  |
| by latitude, 6-D duchon k=6, flexible(probit), 768 rows | 768 | **124** |  |
| by latitude, 6-D thin plate k=6, flexible(probit), 768 rows | 768 | **123** |  |
| by population, 16-D thin plate k=12, flexible(probit), 768 rows | 768 | **124** |  |
| one region, 3-D matern k=12, marginal slope, 4,800 rows | 4,800 | **198** |  |
| by longitude, 6-D matern k=12, marginal slope, 768 rows | 768 | **126** |  |
| by population, 16-D matern k=12, marginal slope, 768 rows | 768 | failed |  |
| by population, 16-D matern k=24, marginal slope, 768 rows | 768 | over 120 s |  |
| five groups, 7-D default duchon k=9, marginal slope, pooled score law, 20,000 rows | 20,000 | **257** |  |

## Hard models: Error: RMSE to the true mean, as a share of its standard deviation (worst data set)

| model | rows | `gam` | `mgcv_gam` |
|---|--:|--:|--:|
| demand, 5 days | 48 | **0.088** | 0.096 |
| demand, 31 days | 360 | **0.054** | 0.055 |
| disease, 16-D thin plate k=24, 3,200 rows | 3,200 | **0.839** |  |
| disease, 16-D duchon k=24, 3,200 rows | 3,200 | **0.735** | 0.739 |
| disease, 16-D matern k=24, 3,200 rows | 3,200 | 0.739 | **0.721** |
| one region, 16-D thin plate k=6, 4,800 rows | 4,800 | **0.821** |  |
| one region, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.803** |  |
| one region, 16-D thin plate k=24, 4,800 rows | 4,800 | **0.811** |  |
| one region, 16-D duchon k=6, 4,800 rows | 4,800 | **0.805** | 0.806 |
| one region, 16-D duchon k=12, 4,800 rows | 4,800 | 0.808 | **0.806** |
| one region, 16-D duchon k=6, 48 rows | 48 | 0.935 | **0.927** |
| one region, 16-D duchon k=6, 96 rows | 96 | 0.830 | **0.812** |
| one region, 16-D duchon k=6, 480 rows | 480 | 0.818 | **0.814** |
| one region, 16-D duchon k=4, 9 rows | 9 | 0.561 | **0.553** |
| one region, 16-D duchon k=4, 16 rows | 16 | 0.799 | **0.686** |
| one region, 16-D duchon k=4, 48 rows | 48 | 0.924 | **0.891** |
| one region, 16-D duchon k=24, 4,800 rows | 4,800 | 0.803 | **0.803** |
| one region, 16-D matern k=6, 4,800 rows | 4,800 | 0.818 | **0.804** |
| one region, 16-D matern k=12, 4,800 rows | 4,800 | **0.803** | 0.804 |
| one region, 16-D matern k=24, 4,800 rows | 4,800 | **0.799** | 0.805 |
| one region, 3-D thin plate k=6, 4,800 rows | 4,800 | 0.887 | **0.879** |
| one region, 3-D thin plate k=12, 4,800 rows | 4,800 | **0.858** | 0.860 |
| one region, 3-D thin plate k=24, 4,800 rows | 4,800 | 0.856 | **0.852** |
| one region, 3-D duchon k=6, 4,800 rows | 4,800 | 0.874 | **0.871** |
| one region, 3-D duchon k=12, 4,800 rows | 4,800 | **0.858** | 0.858 |
| one region, 3-D duchon k=24, 4,800 rows | 4,800 | **0.853** | 0.854 |
| one region, 3-D matern k=6, 4,800 rows | 4,800 | 0.875 | **0.863** |
| one region, 3-D matern k=12, 4,800 rows | 4,800 | **0.855** | 0.857 |
| one region, 3-D matern k=24, 4,800 rows | 4,800 | 0.854 | **0.853** |
| clusters, 16-D thin plate k=12, 4,800 rows | 4,800 | **0.309** |  |
| clusters, 16-D duchon k=12, 4,800 rows | 4,800 | 0.282 | **0.276** |
| clusters, 16-D matern k=12, 4,800 rows | 4,800 | 0.278 | **0.245** |
| clusters, 4-D thin plate k=6, 4,800 rows | 4,800 | 0.348 | **0.215** |
| clusters, 4-D thin plate k=12, 4,800 rows | 4,800 | 0.282 | **0.215** |
| clusters, 4-D thin plate k=24, 4,800 rows | 4,800 | 0.215 | **0.208** |
| clusters, 4-D duchon k=6, 4,800 rows | 4,800 | 0.332 | **0.297** |
| clusters, 4-D duchon k=12, 4,800 rows | 4,800 | 0.291 | **0.264** |
| clusters, 4-D duchon k=24, 4,800 rows | 4,800 | 0.251 | **0.195** |
| clusters, 4-D matern k=6, 4,800 rows | 4,800 | **0.281** | 0.346 |
| clusters, 4-D matern k=12, 4,800 rows | 4,800 | failed | **0.278** |
| clusters, 4-D matern k=24, 4,800 rows | 4,800 | 0.215 | **0.195** |
| by population, 16-D thin plate k=6, 768 rows | 768 | **1.001** |  |
| by population, 16-D thin plate k=12, 768 rows | 768 | **1.000** |  |
| by population, 16-D thin plate k=24, 768 rows | 768 | **0.859** |  |
| by population, 16-D duchon k=6, 768 rows | 768 | **1.004** | 1.005 |
| by population, 16-D duchon k=12, 768 rows | 768 | 0.999 | **0.948** |
| by population, 16-D duchon k=24, 768 rows | 768 | 0.828 | **0.821** |
| by population, 16-D matern k=6, 768 rows | 768 | 0.997 | **0.862** |
| by population, 16-D matern k=12, 768 rows | 768 | failed | **0.862** |
| by population, 16-D matern k=24, 768 rows | 768 | 0.858 | **0.792** |
| by population, 16-D duchon k=50, 768 rows | 768 | 0.873 | **0.818** |
| by population, 16-D duchon k=50, marginal slope, one range per axis, 768 rows | 768 | **0.849** |  |
| by latitude, 6-D thin plate k=6, 768 rows | 768 | **1.001** | 5.027 |
| by latitude, 6-D thin plate k=12, 768 rows | 768 | **1.032** | 5.027 |
| by latitude, 6-D thin plate k=24, 768 rows | 768 | **1.016** | 5.027 |
| by latitude, 6-D duchon k=6, 768 rows | 768 | **1.001** | 1.001 |
| by latitude, 6-D duchon k=12, 768 rows | 768 | **1.001** | 1.001 |
| by latitude, 6-D duchon k=24, 768 rows | 768 | **1.001** | 1.001 |
| by latitude, 6-D matern k=6, 768 rows | 768 | 1.001 | **1.001** |
| by latitude, 6-D matern k=12, 768 rows | 768 | **1.001** | 1.001 |
| by latitude, 6-D matern k=24, 768 rows | 768 | 1.001 | **1.001** |
| by longitude, 6-D thin plate k=6, 768 rows | 768 | **0.925** | 2.266 |
| by longitude, 6-D thin plate k=12, 768 rows | 768 | **0.938** | 2.266 |
| by longitude, 6-D thin plate k=24, 768 rows | 768 | **0.933** | 2.266 |
| by longitude, 6-D duchon k=6, 768 rows | 768 | **0.926** | 0.926 |
| by longitude, 6-D duchon k=12, 768 rows | 768 | **0.925** | 0.926 |
| by longitude, 6-D duchon k=24, 768 rows | 768 | 0.924 | **0.922** |
| by longitude, 6-D matern k=6, 768 rows | 768 | 0.928 | **0.927** |
| by longitude, 6-D matern k=12, 768 rows | 768 | 0.935 | **0.928** |
| by longitude, 6-D matern k=24, 768 rows | 768 | **0.922** | 0.923 |
| fractional, 1-D matern k=24, 409 rows | 409 | **0.091** | 0.091 |
| random walk, 1-D matern k=24, 409 rows | 409 | 0.232 | **0.232** |
| sine, 1-D matern k=24, 409 rows | 409 | 0.007 | **0.007** |
| cliff, 16-D matern k=16, 4,800 rows | 4,800 | 0.363 | **0.363** |
| one region, 16-D thin plate k=12, flexible(probit), 4,800 rows | 4,800 | **0.801** |  |
| one region, 16-D thin plate k=24, flexible(probit), 4,800 rows | 4,800 | **0.807** |  |
| by latitude, 6-D thin plate k=24, flexible(probit), 768 rows | 768 | **1.016** |  |
| one region, 16-D thin plate k=6, flexible(probit), 4,800 rows | 4,800 | **0.809** |  |
| by population, 16-D thin plate k=24, flexible(probit), 768 rows | 768 | **0.853** |  |
| by population, 16-D thin plate k=6, flexible(probit), 768 rows | 768 | **1.001** |  |
| by latitude, 6-D duchon k=12, flexible(probit), 768 rows | 768 | **1.001** |  |
| by latitude, 6-D duchon k=24, flexible(probit), 768 rows | 768 | **1.001** |  |
| by latitude, 6-D duchon k=6, flexible(probit), 768 rows | 768 | **1.001** |  |
| by latitude, 6-D thin plate k=6, flexible(probit), 768 rows | 768 | **1.001** |  |
| by population, 16-D thin plate k=12, flexible(probit), 768 rows | 768 | **0.999** |  |
| one region, 3-D matern k=12, marginal slope, 4,800 rows | 4,800 | **0.865** |  |
| by longitude, 6-D matern k=12, marginal slope, 768 rows | 768 | **0.935** |  |
| by population, 16-D matern k=12, marginal slope, 768 rows | 768 | failed |  |
| by population, 16-D matern k=24, marginal slope, 768 rows | 768 | over 120 s |  |
| five groups, 7-D default duchon k=9, marginal slope, pooled score law, 20,000 rows | 20,000 | **0.050** |  |

## Hard models: Against the last known result

Log loss of a new observation, and the time of the fit. The old numbers (hard.tsv) are cross-validated on other draws of the same kind of data, so only clear differences mean something.

| model | gam | mgcv | gam then | mgcv then | gam, s | gam then, s | |
|---|--:|--:|--:|--:|--:|--:|---|
| demand, 5 days |  |  |  |  | 0.0284 |  | no score was ever published |
| demand, 31 days |  |  |  |  | 0.0285 |  | no score was ever published |
| disease, 16-D thin plate k=24, 3,200 rows | 0.6636 |  |  |  | 0.198 |  | hit the suite's time limit on 2026-12-14 |
| disease, 16-D duchon k=24, 3,200 rows | 0.6480 | 0.6487 | 0.6610 | 0.6477 | 0.175 | 2.01 |  |
| disease, 16-D matern k=24, 3,200 rows | 0.6489 | 0.6462 |  |  | 4.11 |  | no score was ever published |
| one region, 16-D thin plate k=6, 4,800 rows | 0.2530 |  |  |  | 0.136 |  | mgcv cannot fit it |
| one region, 16-D thin plate k=12, 4,800 rows | 0.2475 |  |  |  | 0.155 |  | mgcv cannot fit it |
| one region, 16-D thin plate k=24, 4,800 rows | 0.2499 |  |  |  | 0.742 |  | mgcv cannot fit it |
| one region, 16-D duchon k=6, 4,800 rows | 0.2476 | 0.2478 | 0.2491 | 0.2498 | 0.138 | 2.3 |  |
| one region, 16-D duchon k=12, 4,800 rows | 0.2484 | 0.2477 | 0.2486 | 0.2489 | 0.163 | 2.99 |  |
| one region, 16-D duchon k=6, 48 rows | 0.2393 | 0.2313 |  |  | 0.0198 |  | gam refused it on 2026-12-14: identified rank not certified constant |
| one region, 16-D duchon k=6, 96 rows | 0.2755 | 0.2692 |  |  | 0.0225 |  | no score was ever published |
| one region, 16-D duchon k=6, 480 rows | 0.2431 | 0.2411 | 0.2463 | 0.2464 | 0.0541 | 0.454 |  |
| one region, 16-D duchon k=4, 9 rows | 2.9447 | 4.1358 | 0.5057 | 0.6712 | 0.111 | 0.389 | gam refused it on 2026-12-14: identified rank not certified constant |
| one region, 16-D duchon k=4, 16 rows | 1.5675 | 0.3983 | 0.4800 | 0.4993 | 0.178 | 0.358 |  |
| one region, 16-D duchon k=4, 48 rows | 0.2359 | 0.2269 |  |  | 0.0164 |  | gam refused it on 2026-12-14: identified rank not certified constant |
| one region, 16-D duchon k=24, 4,800 rows | 0.2473 | 0.2474 | 0.2474 | 0.2484 | 0.887 | 28.3 |  |
| one region, 16-D matern k=6, 4,800 rows | 0.2520 | 0.2469 |  |  | 0.832 |  | mgcv uses 18 functions; no score was ever published |
| one region, 16-D matern k=12, 4,800 rows | 0.2477 | 0.2469 |  |  | 1.17 |  | mgcv uses 18 functions; no score was ever published |
| one region, 16-D matern k=24, 4,800 rows | 0.2461 | 0.2474 |  |  | 2.82 |  | no score was ever published |
| one region, 3-D thin plate k=6, 4,800 rows | 0.2734 | 0.2728 | 0.2668 | 0.2693 | 0.175 | 3.35 | mgcv uses 11 functions |
| one region, 3-D thin plate k=12, 4,800 rows | 0.2650 | 0.2670 | 0.2595 | 0.2674 | 0.512 | 1.82 |  |
| one region, 3-D thin plate k=24, 4,800 rows | 0.2640 | 0.2632 | 0.2578 | 0.2578 | 1.26 | 4.95 |  |
| one region, 3-D duchon k=6, 4,800 rows | 0.2701 | 0.2684 | 0.2628 | 0.2628 | 0.113 | 2.13 |  |
| one region, 3-D duchon k=12, 4,800 rows | 0.2644 | 0.2645 | 0.2578 | 0.2578 | 0.45 | 12.7 |  |
| one region, 3-D duchon k=24, 4,800 rows | 0.2630 | 0.2636 | 0.2578 | 0.2578 | 1.21 | 24.7 |  |
| one region, 3-D matern k=6, 4,800 rows | 0.2695 | 0.2661 |  |  | 0.921 |  | no score was ever published |
| one region, 3-D matern k=12, 4,800 rows | 0.2641 | 0.2642 |  |  | 1.45 |  | no score was ever published |
| one region, 3-D matern k=24, 4,800 rows | 0.2634 | 0.2632 |  |  | 2.56 |  | hit the suite's time limit on 2026-12-14 |
| clusters, 16-D thin plate k=12, 4,800 rows | 0.3399 |  |  |  | 0.16 |  | no score was ever published |
| clusters, 16-D duchon k=12, 4,800 rows | 0.3374 | 0.3373 | 0.3414 | 0.3414 | 0.169 | 32.2 |  |
| clusters, 16-D matern k=12, 4,800 rows | 0.3382 | 0.3363 |  |  | 1.67 |  | mgcv uses 18 functions; no score was ever published |
| clusters, 4-D thin plate k=6, 4,800 rows | 0.3429 | 0.3373 | 0.3332 | 0.3263 | 0.187 | 6.25 | mgcv uses 16 functions |
| clusters, 4-D thin plate k=12, 4,800 rows | 0.3387 | 0.3373 | 0.3270 | 0.3263 | 0.188 | 27.4 | mgcv uses 16 functions |
| clusters, 4-D thin plate k=24, 4,800 rows | 0.3362 | 0.3358 | 0.3255 | 0.3252 | 2.72 | 2.79 |  |
| clusters, 4-D duchon k=6, 4,800 rows | 0.3434 | 0.3399 | 0.3275 | 0.3275 | 0.119 | 2.48 |  |
| clusters, 4-D duchon k=12, 4,800 rows | 0.3390 | 0.3375 | 0.3251 | 0.3251 | 0.147 | 19.5 |  |
| clusters, 4-D duchon k=24, 4,800 rows | 0.3368 | 0.3344 | 0.3234 | 0.3234 | 1.03 | 10.7 |  |
| clusters, 4-D matern k=6, 4,800 rows | 0.3389 | 0.3431 |  |  | 1.59 |  | no score was ever published |
| clusters, 4-D matern k=12, 4,800 rows |  | 0.3378 |  |  |  |  | gam failed 1 of 1; no score was ever published |
| clusters, 4-D matern k=24, 4,800 rows | 0.3351 | 0.3344 |  |  | 4.71 |  | no score was ever published |
| by population, 16-D thin plate k=6, 768 rows | 0.5106 |  |  |  | 0.0362 |  | mgcv cannot fit it |
| by population, 16-D thin plate k=12, 768 rows | 0.5104 |  |  |  | 0.0391 |  | mgcv cannot fit it |
| by population, 16-D thin plate k=24, 768 rows | 0.4929 |  |  |  | 0.237 |  | mgcv cannot fit it |
| by population, 16-D duchon k=6, 768 rows | 0.5111 | 0.5111 | 0.4419 | 0.4419 | 0.0329 | 0.404 |  |
| by population, 16-D duchon k=12, 768 rows | 0.5104 | 0.5044 | 0.4414 | 0.4411 | 0.0389 | 0.454 |  |
| by population, 16-D duchon k=24, 768 rows | 0.4896 | 0.4885 | 0.4390 | 0.4354 | 0.746 | 0.948 |  |
| by population, 16-D matern k=6, 768 rows | 0.5107 | 0.4935 |  |  | 3.57 |  | mgcv uses 18 functions; no score was ever published |
| by population, 16-D matern k=12, 768 rows |  | 0.4935 |  |  |  |  | gam failed 1 of 1; mgcv uses 18 functions; no score was ever published |
| by population, 16-D matern k=24, 768 rows | 0.4928 | 0.4850 |  |  | 3.39 |  | no score was ever published |
| by population, 16-D duchon k=50, 768 rows | 0.4949 | 0.4881 | 0.5176 | 0.5187 | 2.46 | 2.03 |  |
| by population, 16-D duchon k=50, marginal slope, one range per axis, 768 rows | 0.4925 |  |  |  | 0.799 |  | no score was ever published |
| by latitude, 6-D thin plate k=6, 768 rows | 0.1702 | 0.4595 | 0.2043 | 0.2056 | 0.0362 | 0.114 | mgcv uses 85 functions |
| by latitude, 6-D thin plate k=12, 768 rows | 0.1709 | 0.4595 |  |  | 0.107 |  | mgcv uses 85 functions; no score was ever published |
| by latitude, 6-D thin plate k=24, 768 rows | 0.1706 | 0.4595 | 0.2047 | 0.2056 | 0.243 | 0.289 | mgcv uses 85 functions |
| by latitude, 6-D duchon k=6, 768 rows | 0.1702 | 0.1702 | 0.2048 | 0.2048 | 0.0294 | 0.0896 |  |
| by latitude, 6-D duchon k=12, 768 rows | 0.1702 | 0.1702 | 0.2047 | 0.2048 | 0.037 | 0.144 |  |
| by latitude, 6-D duchon k=24, 768 rows | 0.1702 | 0.1702 | 0.2048 | 0.2048 | 0.0571 | 0.236 |  |
| by latitude, 6-D matern k=6, 768 rows | 0.1702 | 0.1702 |  |  | 0.427 |  | mgcv uses 8 functions; no score was ever published |
| by latitude, 6-D matern k=12, 768 rows | 0.1702 | 0.1702 |  |  | 0.954 |  | no score was ever published |
| by latitude, 6-D matern k=24, 768 rows | 0.1702 | 0.1702 |  |  | 1.4 |  | no score was ever published |
| by longitude, 6-D thin plate k=6, 768 rows | 0.2431 | 0.5863 | 0.2835 | 0.2840 | 0.0376 | 0.75 | mgcv uses 85 functions |
| by longitude, 6-D thin plate k=12, 768 rows | 0.2449 | 0.5863 | 0.2901 | 0.2840 | 0.162 | 1.12 | mgcv uses 85 functions |
| by longitude, 6-D thin plate k=24, 768 rows | 0.2444 | 0.5863 | 0.2897 | 0.2840 | 0.289 | 6.83 | mgcv uses 85 functions |
| by longitude, 6-D duchon k=6, 768 rows | 0.2433 | 0.2433 | 0.2873 | 0.2873 | 0.0322 | 0.393 |  |
| by longitude, 6-D duchon k=12, 768 rows | 0.2432 | 0.2433 | 0.2869 | 0.2869 | 0.128 | 0.985 |  |
| by longitude, 6-D duchon k=24, 768 rows | 0.2431 | 0.2429 | 0.2866 | 0.2866 | 0.275 | 0.807 |  |
| by longitude, 6-D matern k=6, 768 rows | 0.2439 | 0.2435 |  |  | 0.257 |  | mgcv uses 8 functions; no score was ever published |
| by longitude, 6-D matern k=12, 768 rows | 0.2446 | 0.2436 |  |  | 1.35 |  | no score was ever published |
| by longitude, 6-D matern k=24, 768 rows | 0.2430 | 0.2431 |  |  | 1.88 |  | no score was ever published |
| fractional, 1-D matern k=24, 409 rows |  |  |  |  | 0.0989 |  | no score was ever published |
| random walk, 1-D matern k=24, 409 rows |  |  |  |  | 0.0875 |  | no score was ever published |
| sine, 1-D matern k=24, 409 rows |  |  |  |  | 0.0899 |  | no score was ever published |
| cliff, 16-D matern k=16, 4,800 rows | 0.2504 | 0.2443 |  |  | 1.52 |  | mgcv uses 18 functions; no score was ever published |
| one region, 16-D thin plate k=12, flexible(probit), 4,800 rows | 0.2467 |  |  |  | 6.07 |  | gam refused it in the old suite: the outer search ended at a point it could not certify |
| one region, 16-D thin plate k=24, flexible(probit), 4,800 rows | 0.2485 |  |  |  | 7.71 |  | gam refused it in the old suite: the outer search ended at a point it could not certify |
| by latitude, 6-D thin plate k=24, flexible(probit), 768 rows | 0.1705 |  |  |  | 0.639 |  | gam refused it in the old suite: two ways to compute the criterion disagreed |
| one region, 16-D thin plate k=6, flexible(probit), 4,800 rows | 0.2481 |  |  |  | 6.5 |  | gam refused it in the old suite: the search for the smoothing parameters gave no certified result |
| by population, 16-D thin plate k=24, flexible(probit), 768 rows | 0.4922 |  |  |  | 1.18 |  | gam refused it in the old suite: the search for the smoothing parameters gave no certified result |
| by population, 16-D thin plate k=6, flexible(probit), 768 rows | 0.5106 |  |  |  | 1.67 |  | gam refused it in the old suite: the search for the smoothing parameters gave no certified result |
| by latitude, 6-D duchon k=12, flexible(probit), 768 rows | 0.1702 |  |  |  | 2.35 |  | gam refused it in the old suite: a direction of the link curve was not identified |
| by latitude, 6-D duchon k=24, flexible(probit), 768 rows | 0.1702 |  |  |  | 2.48 |  | gam refused it in the old suite: a direction of the link curve was not identified |
| by latitude, 6-D duchon k=6, flexible(probit), 768 rows | 0.1702 |  |  |  | 2.19 |  | gam refused it in the old suite: a direction of the link curve was not identified |
| by latitude, 6-D thin plate k=6, flexible(probit), 768 rows | 0.1702 |  |  |  | 2.29 |  | gam refused it in the old suite: the link and the smooth did not settle |
| by population, 16-D thin plate k=12, flexible(probit), 768 rows | 0.5104 |  |  |  | 0.672 |  | gam refused it in the old suite: the link and the smooth did not settle |
| one region, 3-D matern k=12, marginal slope, 4,800 rows | 0.2672 |  |  |  | 21.8 |  | gam refused it in the old suite: the outer search ended at a point it could not certify |
| by longitude, 6-D matern k=12, marginal slope, 768 rows | 0.2444 |  |  |  | 4.49 |  | gam refused it in the old suite: the outer search ended at a point it could not certify |
| by population, 16-D matern k=12, marginal slope, 768 rows |  |  |  |  |  |  | gam failed 1 of 1; gam refused it in the old suite: the outer search ended at a point it could not certify |
| by population, 16-D matern k=24, marginal slope, 768 rows |  |  |  |  |  |  | gam failed 1 of 1; gam refused it in the old suite: the outer search ended at a point it could not certify |
| five groups, 7-D default duchon k=9, marginal slope, pooled score law, 20,000 rows | 0.5644 |  |  |  | 3.95 |  | new; the old suite had no model of this kind |

## Hard models: Fits that did not finish

- `gam`, clusters, 4-D matern k=12, 4,800 rows, 4,800 rows, seed 0: exit 1: variant: EstimationError::RemlOptimizationFailed / category: convergence / help: There is no model, because the fit stopped before it reached an optimum. Try fewer terms or a smaller k, and look for a separated outcome, extreme values, or two columns that carry the same information. If that does not help, please report this message at https://github.com/SauersML/gam/issues.
- `gam`, by population, 16-D matern k=12, 768 rows, 768 rows, seed 0: exit 1: variant: EstimationError::RemlOptimizationFailed / category: convergence / help: There is no model, because the fit stopped before it reached an optimum. Try fewer terms or a smaller k, and look for a separated outcome, extreme values, or two columns that carry the same information. If that does not help, please report this message at https://github.com/SauersML/gam/issues.
- `gam`, by population, 16-D matern k=12, marginal slope, 768 rows, 768 rows, seed 0: exit 1: variant: EstimationError::RemlDidNotConverge / category: convergence / help: There is no model, because the fit stopped before it reached an optimum. Try fewer terms or a smaller k, and look for a separated outcome, extreme values, or two columns that carry the same information. If that does not help, please report this message at https://github.com/SauersML/gam/issues.
- `gam`, by population, 16-D matern k=24, marginal slope, 768 rows, 768 rows, seed 0: over 120 s
