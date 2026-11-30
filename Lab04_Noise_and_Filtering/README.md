# Lab 4: Noise and Filtering

## 1. Add Different Noise Types

I added Gaussian noise and salt-and-pepper noise to the original image using MATLAB. I noticed that Gaussian noise creates random brightness variations, while salt-and-pepper noise creates random black and white pixels.

![Noise Types](screenshots/lab4_section1.png)

## 2. Compute Image Quality Metrics

I calculated the Mean Squared Error (MSE) and Signal-to-Noise Ratio (SNR) for both noisy images.

| Noise Type | MSE | SNR |
|---|---:|---:|
| Gaussian | 0.0096 | 11.51 dB |
| Salt and pepper | 0.0158 | 9.34 dB |

Salt-and-pepper noise produced a higher MSE and lower SNR than Gaussian noise. This means it caused more damage to the original image in my experiment.

## 3. Linear Filtering

<img width="570" height="237" alt="image" src="https://github.com/user-attachments/assets/859529cf-03dc-49ae-a6f2-161dd3d32b92" />


I applied mean and Gaussian filters to both noisy images. These filters reduced noise by averaging neighbouring pixel values. However, linear filtering can also make image details and edges less sharp.

## 4. Non-linear Filtering (Median)

I applied a 3x3 median filter to both noisy images. I noticed that the median filter was particularly effective at removing salt-and-pepper noise.

![Filtering Comparison](screenshots/lab4_section2.png)

## 5. Compare Metrics After Filtering

<img width="542" height="267" alt="image" src="https://github.com/user-attachments/assets/673a0b38-952b-4cf7-89d8-64193d3e3c9b" />


I calculated the MSE after applying the three filters.

**Salt-and-pepper noise:**

| Filter | MSE |
|---|---:|
| Mean | 0.0021 |
| Median | 0.0001 |
| Gaussian | 0.0031 |

The median filter gave the best result for salt-and-pepper noise.

**Gaussian noise:**

| Filter | MSE |
|---|---:|
| Mean | 0.0013 |
| Median | 0.0019 |
| Gaussian | 0.0019 |

The mean filter gave the lowest MSE for Gaussian noise in my experiment.

## 6. Reflections

**1. Which noise is best removed by the median filter? Why?**

The median filter is best for salt-and-pepper noise. It removes isolated black and white pixels by replacing them with the median value of their neighbourhood.

**2. Why does linear filtering blur edges more?**

Linear filters calculate averages of neighbouring pixels. This can reduce the difference between pixels on opposite sides of an edge, making the image look blurred.

**3. How could we design adaptive filters to preserve detail?**

An adaptive filter could analyse the local image area and apply different filtering strengths. It could reduce noise in smooth areas while preserving important edges and details.

## AI Usage

I used AI to help understand MATLAB functions and image-processing concepts. I ran and tested the MATLAB code myself.
