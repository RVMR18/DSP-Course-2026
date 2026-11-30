# Lab 6 – Mini Project: Integrated Image Processing

## 1. Introduction

The aim of this mini project was to combine different image processing techniques that I learned during the previous labs. For this project, I selected a misty mountain landscape image containing trees and mountains.

I wanted to process the image and observe how filtering, contrast enhancement, edge detection and frequency-domain filtering affect the final result.

## 2. Image Processing Pipeline

I used MATLAB to develop a small image processing pipeline. The selected image was loaded and converted from RGB to grayscale before applying the different processing methods.

### 2.1 Image Loading and Grayscale Conversion

First, I loaded my selected image, `mountain_landscape.jpg`, into MATLAB. The original image was an RGB image with three colour channels.

I converted it into a grayscale image using `rgb2gray()` and changed the pixel values into double format using `im2double()`.

This made the image suitable for the following processing operations.

### 2.2 Noise Removal Using Median Filtering

Next, I applied a 3 × 3 median filter using the `medfilt2()` function.

The median filter replaces each pixel with the median value of its neighbouring pixels. This method can reduce small noise while preserving edges better than some simple averaging filters.

In my image, the difference after filtering was quite small, but the filtered image looked slightly smoother.

### 2.3 Contrast Enhancement

After filtering, I used the `imadjust()` function to improve the contrast of the image.

I used the input range `[0.2 0.8]` and output range `[0 1]`.

This operation stretched the intensity values and changed the contrast of the landscape. However, I noticed that the enhanced image became darker in some areas, especially because the image contains fog and naturally low-contrast regions.

### 2.4 Edge Detection Using Canny

I used the Canny edge detection method with the threshold values `[0.1 0.25]`.

The purpose was to identify boundaries and areas where the image intensity changes.

The result showed white lines against a black background. Some tree outlines and mountain boundaries were detected. However, some details were difficult to detect because of the fog in the original image.

### 2.5 Frequency-Domain Filtering

For the next stage, I converted the enhanced image into the frequency domain using `fft2()`.

I used `fftshift()` to move the low-frequency components to the centre of the frequency spectrum. Then I created a circular low-pass filter mask to remove high-frequency components.

Finally, I used `ifft2()` to convert the filtered image back into the spatial domain.

The low-pass filtered image looked blurrier than the contrast-enhanced image. This happened because high-frequency components, which contain fine details and sharp changes, were reduced.

## 3. Results and Observations

The final MATLAB output displayed five images together:

1. Original grayscale image.
2. Median-filtered image.
3. Contrast-enhanced image.
4. Canny edge detection result.
5. Frequency-domain low-pass filtered image.

From the results, I observed that each processing method changed the image in a different way.

The median filter produced a slightly smoother image. Contrast enhancement changed the visibility of the landscape details. Canny detected some important boundaries, while the low-pass filter reduced fine details and made the image smoother.

## 4. Improvements and Limitations

The main advantage of this pipeline is that several image processing techniques can be combined to analyse the same image.

However, I also noticed some limitations:

- The median filter did not produce a very large visible difference because the original image did not contain much obvious noise.
- Contrast enhancement made some areas darker instead of improving all details equally.
- Fog reduced the contrast between trees and mountains, which made some edges difficult to detect.
- Low-pass filtering removed some useful fine details together with high-frequency components.

The results could be improved by testing different contrast limits, Canny thresholds and low-pass filter sizes.

## 5. Conclusion

In this mini project, I combined several image processing techniques into one MATLAB pipeline using my selected mountain landscape image.

I learned how spatial filtering, contrast enhancement, edge detection and frequency-domain filtering work together.

The project also helped me understand that different processing methods have different effects on an image. Some methods can improve visibility, while others can remove important details.

Overall, this project helped me practise and combine the image processing concepts that I studied in the previous labs.
