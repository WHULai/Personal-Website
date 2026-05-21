---
title: "Bland–Altman Plot"
description: ""
publishDate: "2 Sep 2025"
updateDate: "3 Sep 2025"
tags: ["Scientific Plotting", "R", "Python", "MATLAB"]
---

# About the Bland-Altaman Plot

> A **Bland–Altman plot** (**difference plot**) in [analytical chemistry](https://en.wikipedia.org/wiki/Analytical_chemistry) or [biomedicine](https://en.wikipedia.org/wiki/Biomedicine) is a method of [data plotting](https://en.wikipedia.org/wiki/Data_plot) used in analyzing the agreement between two different [assays](https://en.wikipedia.org/wiki/Assay). It is identical to a **[Tukey](https://en.wikipedia.org/wiki/John_Tukey) mean-difference plot**, the name by which it is known in other fields, but was popularised in [medical statistics](https://en.wikipedia.org/wiki/Medical_statistics) by [J. Martin Bland](https://en.wikipedia.org/wiki/J._Martin_Bland) and [Douglas G. Altman](https://en.wikipedia.org/wiki/Doug_Altman).

> Consider a sample consisting of $n$ observations (for example, objects of unknown volume). Both assays (for example, different methods of volume measurement) are performed on each sample, resulting in $2n$ data points. Each of the $n$ samples is then represented on the graph by assigning the mean of the two measurements as the $x$-value, and the difference between the two values as the $y$-value.
>
> The [Cartesian coordinates](https://en.wikipedia.org/wiki/Cartesian_coordinate_system) of a given sample $S$ with values of $S_1$ and $S_2$ determined by the two assays is
>
> $$
> S(x, y)=\left(\frac{S_1+S_2}{2}, S_1-S_2\right)
> $$
> For comparing the dissimilarities between the two sets of samples independently from their mean values, it is more appropriate to look at the ratio of the pairs of measurements. Log transformation (base 2) of the measurements before the analysis will enable the standard approach to be used; so the plot will be given by the following equation:
>
> $$
> S(x, y)=\left(\frac{\log _2 S_1+\log _2 S_2}{2}, \log _2 S_1-\log _2 S_2\right)
> $$
> This version of the plot is used in [MA plot](https://en.wikipedia.org/wiki/MA_plot).

# Draw B-A Plot with `R`

Data is from original 1986 Lancet paper[^1], you can download it on [Github](https://github.com/deepankardatta/blandr/blob/master/data-raw/bland.altman.PEFR.1986.csv)

```r
data <- read.csv("data.csv")
head(data)
```

```text
  WrightFirst WrightSecond MiniWrightFirst MiniWrightSecond
1         494          490             512              525
2         395          397             430              415
3         516          512             520              508
4         434          401             428              444
5         476          470             500              500
6         557          611             600              625
```



## With Library `BlandAltmanLeh`

```r
library(BlandAltmanLeh)
bland.altman.plot(data$WrightFirst, data$MiniWrightFirst,
                  main = "Bland-Altman Plot: WrightFirst vs MiniWrightFirst",
                  xlab = "Mean of WrightFirst and MiniWrightFirst",
                  ylab = "Difference (WrightFirst - MiniWrightFirst)")
```

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902203745780.png)

## With Library `blandr`

```r
library(blandr)
blandr.draw(
  method1 = data$WrightFirst,
  method2 = data$MiniWrightFirst
)
```

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902204441807.png)

## Beautify with `ggplot2`

```r
library(ggplot2)

my_purple <- "#956daf"

# Load your data
data <- read.csv("data.csv") # Assuming your data is in a CSV file named data.csv

# Calculate the difference and mean
mean_values <- (data$WrightFirst + data$MiniWrightFirst) / 2
diff_values <- data$WrightFirst - data$MiniWrightFirst

# Calculating consistency bounds
mean_diff <- mean(diff_values)
sd_diff <- sd(diff_values)
upper_limit <- mean_diff + 1.96 * sd_diff
lower_limit <- mean_diff - 1.96 * sd_diff

p <- ggplot(data.frame(mean_values, diff_values), aes(x = mean_values, y = diff_values)) +
  geom_point(size = 9, color = "#86d5bc", alpha = .7) +
  geom_hline(aes(yintercept = mean_diff), color = "black", size = 1.2, linetype = "solid") +
  geom_hline(aes(yintercept = lower_limit), color = my_purple, size = 1.2, linetype = "dashed") +
  geom_hline(aes(yintercept = upper_limit), color = my_purple, size = 1.2, linetype = "dashed") +
  geom_text(aes(x = Inf, y = mean_diff, label = sprintf("Mean = %.3f", mean_diff)),
            hjust = 1.1, vjust = 1.5, color = "black", size = 12, family = "Arial") +
  geom_text(aes(x = Inf, y = lower_limit,
                label = sprintf("-1.96 SD = %.3f", lower_limit)),
            hjust = 1.1, vjust = 1.5, color = my_purple, size = 12, family = "Arial") +
  geom_text(aes(x = Inf, y = upper_limit,
                label = sprintf("+1.96 SD = %.3f", upper_limit)),
            hjust = 1.1, vjust = -0.5, color = my_purple, size = 12, family = "Arial") +
  labs(x = "Means", y = "Differences") +
  scale_y_continuous(limits = c(-100, 100)) +
  theme_test(
      base_line_size = 2,
      base_rect_size = 3,
      base_family = "Arial"
    ) +
      theme(
        # Font size of axis
        axis.title.x = element_text(size=42, color = "black", family = "Arial"),
        axis.text.x = element_text(size=32, color = "black", family = "Arial"),
        axis.text.y = element_text(size=32, color = "black", family = "Arial"),
        axis.title.y = element_text(size=42, color = "black", family = "Arial"),
        # Set ticks to minus
        axis.ticks.length.y = unit(-0.5, 'cm'),
        axis.ticks.length.x = unit(-0.5, 'cm'),
        # Minor ticks
        axis.minor.ticks.length.y = unit(-0.3, 'cm'),
  )

ggsave("Bland-Altman.png", height = 8, width = 10, dpi = 300, plot = p)
```

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250903020951640.png)

# Draw B-A Plot with `Python`

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# Load data
data = pd.read_csv('data.csv')

# Calculate the difference and mean
data['mean'] = (data['WrightFirst'] + data['MiniWrightFirst']) / 2
data['diff'] = data['WrightFirst'] - data['MiniWrightFirst']

mean_diff = np.mean(data['diff'])
std_diff = np.std(data['diff'], ddof=1)

# Calculating consistency bounds
upper_limit = mean_diff + 1.96 * std_diff
lower_limit = mean_diff - 1.96 * std_diff

# Set plot style
sns.set(style="whitegrid")

plt.figure(figsize=(10, 6))

# Scatter plot
sns.scatterplot(x='mean', y='diff', data=data, color='blue', s=50)

# Plotting mean lines and consistency limits
plt.axhline(mean_diff, color='red', linestyle='--', linewidth=2, label='Mean difference')
plt.axhline(upper_limit, color='red', linestyle='--', linewidth=1, label='Upper limit of agreement')
plt.axhline(lower_limit, color='red', linestyle='--', linewidth=1, label='Lower limit of agreement')
# Title and label
plt.title('Bland-Altman Plot: WrightFirst vs MiniWrightFirst', fontsize=16)
plt.xlabel('Mean of WrightFirst and MiniWrightFirst', fontsize=14)
plt.ylabel('Difference (WrightFirst - MiniWrightFirst)', fontsize=14)
# Legend
plt.legend()

plt.show()
```

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250903005708999.png)

# Draw B-A Plot with `MATLAB`

```matlab
% Load data
data = readtable('data.csv');

% Calculate the difference and mean
meanValues = (data.WrightFirst + data.MiniWrightFirst) / 2;
diffValues = data.WrightFirst - data.MiniWrightFirst;

meanDiff = mean(diffValues);
stdDiff = std(diffValues);

% Calculating consistency bounds
upperLimit = meanDiff + 1.96 * stdDiff;
lowerLimit = meanDiff - 1.96 * stdDiff;

figure;
hold on;

% Scatter plot
scatter(meanValues, diffValues, 'filled');
xlabel('Mean of WrightFirst and MiniWrightFirst');
ylabel('Difference (WrightFirst - MiniWrightFirst)');
title('Bland-Altman Plot: WrightFirst vs MiniWrightFirst');

% Plotting mean lines and consistency limits
line([min(meanValues) max(meanValues)], [meanDiff meanDiff], 'Color', 'red', 'LineStyle', '--', 'LineWidth', 2);
line([min(meanValues) max(meanValues)], [upperLimit upperLimit], 'Color', 'red', 'LineStyle', '--', 'LineWidth', 1);
line([min(meanValues) max(meanValues)], [lowerLimit lowerLimit], 'Color', 'red', 'LineStyle', '--', 'LineWidth', 1);

% Lengend
legend('Data Points', 'Mean Difference', 'Upper Limit of Agreement', 'Lower Limit of Agreement');

hold off;
```



![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250903155828642.png)


[^1]: Bland, J. M., & Altman, D. (1986). Statistical methods for assessing agreement between two methods of clinical measurement. *The lancet*, *327*(8476), 307-310.
