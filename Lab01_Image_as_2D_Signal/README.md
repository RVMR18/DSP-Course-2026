### Lab 1: Image as a 2D Signal
## 0. Loading and Inspecting an Image

<img width="527" height="382" alt="image" src="https://github.com/user-attachments/assets/0cd77e55-c03b-4d53-8ad6-77abc7c44603" />
<img width="571" height="390" alt="image" src="https://github.com/user-attachments/assets/0753ae51-8734-4a07-a744-60c98979bb2b" />

First, I loaded an image in MATLAB and displayed it. Then I converted the RGB image into a grayscale image. I also checked the image size, data type and pixel value range.



## 1. Quantization and Dynamic Range

<img width="592" height="215" alt="image" src="https://github.com/user-attachments/assets/94e293c3-935c-4a3d-b796-aab623c3393e" />

I compared 8-bit, 6-bit and 4-bit images.

I understood that bit-depth controls how many different intensity levels an image can have. An 8-bit image has 256 levels, while a 6-bit image has 64 levels and a 4-bit image has 16 levels.

When I reduced the bit-depth, the image quality became lower. The 4-bit image showed more visible changes in brightness and banding.

## 2. Histogram and Contrast Stretching

<img width="581" height="391" alt="image" src="https://github.com/user-attachments/assets/965e8696-f724-4321-b431-dc396adde90d" />


I used a histogram to see how the brightness values are distributed in the image. Then I applied contrast stretching using MATLAB. I noticed that contrast stretching makes the image clearer by increasing the difference between dark and bright areas. Some details become easier to see.

## 3. Gamma Correction

<img width="557" height="272" alt="image" src="https://github.com/user-attachments/assets/434efb56-e7b8-46d6-9ca7-f7de51b0326d" />


I tested gamma correction with two different values: 0.6 and 1.6. I noticed that gamma 0.6 makes the image brighter, while gamma 1.6 makes it darker. I understood that gamma correction changes image brightness in a nonlinear way.

## 4. Sampling and Aliasing

<img width="627" height="236" alt="image" src="https://github.com/user-attachments/assets/9d9a6db4-082f-4fae-ac0c-71d7543a56ce" />


I reduced the image size to 10% of its original size and then enlarged it again. I noticed that the enlarged image looked more pixelated and lost some details. I understood that reducing the sampling resolution causes information loss and can create aliasing effects.

## 6. Short Reflections

**1. Relate bit-depth to visible banding/posterization you observed.**

When I reduced the bit-depth, the number of available brightness levels became smaller. The 4-bit image showed more visible banding than the 8-bit image because it had fewer intensity levels.

**2. How does contrast stretching change the histogram and visibility of details?**

Contrast stretching spreads the pixel intensity values over a wider range. It increases the difference between dark and bright areas, making some image details easier to see.

**3. Explain why aggressive downsampling causes aliasing (reference Nyquist).**

Aggressive downsampling removes many pixels from the original image. If the sampling rate is too low to represent the image details according to the Nyquist principle, aliasing can occur. Some details are lost or appear incorrectly.
