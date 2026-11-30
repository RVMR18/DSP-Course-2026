# Lab 5: Edge Detection and Segmentation

## 1. Basic Derivative Filters (Sobel and Prewitt)

<img width="572" height="281" alt="image" src="https://github.com/user-attachments/assets/b8952ede-39bd-4128-9ce5-3afd357415e1" />


I applied Sobel and Prewitt edge detection operators to the grayscale image. Both methods detected edges by identifying changes in image intensity. I compared their results and noticed some differences in the detected edges.


## 2. Canny Edge Detector

<img width="567" height="387" alt="image" src="https://github.com/user-attachments/assets/ea3b85fe-f748-4e49-b52f-d1fc90bd3ff0" />


I applied the Canny edge detector using two threshold values. I noticed that it produced relatively thin and clear edges. Canny uses several processing stages to improve edge detection.


## 3. Laplacian of Gaussian (LoG)

<img width="557" height="390" alt="image" src="https://github.com/user-attachments/assets/a7ab46ad-28b8-478a-acc7-7929f7b0749d" />


I used the Laplacian of Gaussian method to detect edges using zero-crossings. This method first smooths the image and then detects changes in the second derivative.


## 4. Otsu Thresholding

<img width="582" height="305" alt="image" src="https://github.com/user-attachments/assets/2ff0c0a7-ada8-4f22-beab-4b2d9f947341" />


I used MATLAB's `graythresh()` function to calculate an automatic threshold. Then I used `imbinarize()` to convert the grayscale image into a binary image.

I understood that Otsu's method uses the image histogram to find a suitable threshold.


## 5. Label and Visualize Regions

<img width="540" height="390" alt="image" src="https://github.com/user-attachments/assets/663c702d-3726-405e-bfb3-0baa115d8a94" />


I used `bwlabel()` to identify connected white regions in the binary image. Then I used `label2rgb()` to display the regions using different colours.

The MATLAB result identified **89 connected regions** in my binary image.


## 6. Reflections

**1. Which operator gives the thinnest, cleanest edges?**

Canny generally produces thinner and cleaner edges because it uses non-maximum suppression and thresholding to remove unwanted edge responses.

**2. Why does Canny outperform simple gradient filters?**

Canny uses multiple processing stages, including Gaussian smoothing, gradient calculation, non-maximum suppression and hysteresis thresholding. These stages help reduce noise and produce better-connected edges.

**3. How does Otsu relate to histogram-based thresholding?**

Otsu uses the image histogram to automatically select a threshold that separates pixels into two groups. It tries to maximise the separation between the two groups.

## AI Usage

I used AI to help understand MATLAB functions and image-processing concepts. I ran and tested the MATLAB code myself.
