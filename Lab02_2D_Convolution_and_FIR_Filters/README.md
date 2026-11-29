# Lab 2: 2D Convolution and FIR Filters

## 1. Delta Image and Impulse Response

<img width="552" height="401" alt="image" src="https://github.com/user-attachments/assets/35de613c-32ab-4336-b9a2-45bdc62c83d4" />


I created an image with one white pixel in the centre and applied a 3x3 averaging filter. I understood that the impulse response shows how a filter reacts to a single impulse.

## 2. Low-pass Filters

<img width="581" height="202" alt="image" src="https://github.com/user-attachments/assets/dd8b8b33-3880-4ce9-8f1f-38811d372b33" />


I compared 3x3 and 7x7 box filters with a Gaussian filter. All filters blurred the image. The 7x7 box filter produced stronger blurring than the 3x3 filter. The Gaussian filter produced smoother results.

I also learned that a separable Gaussian filter can be applied using two 1D filtering operations.

## 3. Unsharp Masking

<img width="570" height="225" alt="image" src="https://github.com/user-attachments/assets/6f656e20-cadb-46c0-b7e6-fee44d4ad3de" />


I used a Gaussian filter to blur the original image and calculated the difference between the original and blurred images. This difference contains high-frequency details. Adding these details back to the original image made it sharper.

## 4. Edge Detection

<img width="566" height="197" alt="image" src="https://github.com/user-attachments/assets/de049108-3881-4212-b91c-5597c6aaa02e" />


I used Sobel filters in the X and Y directions to detect edges. I also calculated the gradient magnitude and applied a Laplacian filter. I understood that these methods help identify changes in image intensity and detect edges.

## 5. Correlation vs Convolution

I compared convolution using `conv2()` and `imfilter()`. The results were almost identical. I understood that convolution involves flipping the filter kernel before applying it.

## 6. Boundary Handling

<img width="610" height="265" alt="image" src="https://github.com/user-attachments/assets/c470f1da-c8d6-453b-b3fb-3423d9e3dd2d" />


I compared replicate, symmetric and circular boundary methods. I noticed that the image borders can look different depending on how MATLAB handles pixels outside the image.

## 7. Reflections

**1. Why is Gaussian preferred over a large box low-pass filter?**

A Gaussian filter produces smoother blurring and has a better frequency response than a large box filter.

**2. What does separability do for computational cost?**

Separability reduces computation because a 2D filter can be applied using two 1D filters instead of one large 2D operation.

**3. How do boundary modes change corners and edges?**

Different boundary modes handle pixels outside the image differently. Replicate repeats border pixels, symmetric mirrors the image, and circular uses pixels from the opposite side.

## AI Usage

I used AI to help understand MATLAB functions and image-processing concepts. I ran and tested the MATLAB code myself.
