# Lab 3: Frequency-Domain Filtering with fft2

## 1. Magnitude Spectrum

<img width="591" height="282" alt="image" src="https://github.com/user-attachments/assets/60b9f3c8-7b68-444a-bee7-15e6555d2c11" />


I converted the image into the frequency domain using `fft2()` and displayed its magnitude spectrum using `fftshift()` and a logarithmic scale. I noticed that the low-frequency components are concentrated around the centre of the spectrum.

## 2. Ideal and Gaussian Low-pass Filters

<img width="582" height="282" alt="image" src="https://github.com/user-attachments/assets/b889e628-6f71-4fb8-b048-2ea4ea047721" />


I applied ideal and Gaussian low-pass filters in the frequency domain. Both filters reduced high-frequency components and blurred the image. I noticed that the ideal low-pass filter can produce ringing around sharp edges, while the Gaussian filter gives smoother results.

## 3. Applying Low-pass Filters

I multiplied the image spectrum by the low-pass filter masks and used `ifft2()` to convert the results back into the spatial domain.

## 4. Gaussian High-pass Filter

<img width="570" height="290" alt="image" src="https://github.com/user-attachments/assets/48370d81-a5c6-4460-93e5-b5fdb5c6706a" />


I created a Gaussian high-pass filter by subtracting the Gaussian low-pass filter from 1. The result highlights image details and edges by removing low-frequency components.

## 5. Spatial and Frequency-Domain Gaussian Filtering

<img width="557" height="291" alt="image" src="https://github.com/user-attachments/assets/dca9981f-271c-4004-bd26-88e6e80ed715" />


I compared Gaussian filtering using `imfilter()` with frequency-domain filtering using `fft2()`. Both methods produced blurred images. Their results were not exactly identical because the filter settings and boundary handling were different.

## 6. Reflections

**1. Why does ideal LP cause ringing (Gibbs phenomenon)?**

An ideal low-pass filter has a sharp cutoff in the frequency domain. This can create oscillations around sharp edges in the filtered image. This effect is called ringing or the Gibbs phenomenon.

**2. What does `fftshift()` do visually?**

`fftshift()` moves the zero-frequency component to the centre of the spectrum. This makes the frequency spectrum easier to view and understand.

**3. When is frequency-domain filtering computationally preferable?**

Frequency-domain filtering can be preferable when working with large filters or large images. It can be more efficient than direct spatial convolution in some situations.

## AI Usage

I used AI to help understand MATLAB functions and image-processing concepts. I ran and tested the MATLAB code myself.
