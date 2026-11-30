# Lab 7 – Traditional vs AI Gaussian Noise Filtering

## 1. Objective

The objective of this lab was to add Gaussian noise to an image and compare traditional image filtering with an AI-based denoising method.

The experiment compares an adaptive Wiener filter with a pre-trained DnCNN neural network. Image quality was evaluated using MSE, PSNR, and SSIM.

## 2. Image and Gaussian Noise

<img width="1632" height="447" alt="image" src="https://github.com/user-attachments/assets/1d8f9a86-77fd-4e99-b737-dd376ca351f9" />


The MATLAB built-in `cameraman.tif` image was used as the original reference image.

Gaussian noise was added using:

- Noise mean: 0
- Noise standard deviation: 0.04
- Noise variance: 0.0016

The `imnoise()` function was used to generate the noisy image.


## 3. Traditional Filtering – Wiener Filter

The adaptive Wiener filter (`wiener2`) was applied using a 5 × 5 neighbourhood.

The Wiener filter estimates local image statistics and reduces noise while trying to preserve image details.

The filtered image showed a clear improvement compared with the noisy image.

## 4. AI-Based Filtering – DnCNN

A pre-trained DnCNN (Denoising Convolutional Neural Network) model was used with MATLAB's `denoisingNetwork()` and `denoiseImage()` functions.

DnCNN uses a trained deep neural network to identify and remove image noise.

The DnCNN result showed slightly better image quality than the traditional Wiener filter in this experiment.

## 5. Quantitative Evaluation

<img width="607" height="327" alt="image" src="https://github.com/user-attachments/assets/1b39468a-bd8e-4ad0-bd4d-7c8f7592ee95" />


Three image quality metrics were calculated:

- **MSE (Mean Squared Error):** Lower values indicate less difference from the original image.
- **PSNR (Peak Signal-to-Noise Ratio):** Higher values indicate better image quality.
- **SSIM (Structural Similarity Index):** Values closer to 1 indicate greater structural similarity.

### Results

| Method | MSE | PSNR (dB) | SSIM |
|---|---:|---:|---:|
| Noisy Image | 0.001549 | 28.0994 | 0.6300 |
| Traditional (Wiener) | 0.000626 | 32.0319 | 0.8803 |
| AI (DnCNN) | 0.000552 | 32.5839 | 0.8989 |


## 6. Discussion and Conclusion

The results show that both filtering methods improved the quality of the noisy image.

The Wiener filter reduced the noise and improved all three quality metrics compared with the noisy image.

DnCNN achieved the best results in this experiment. It produced the lowest MSE (0.000552), the highest PSNR (32.5839 dB), and the highest SSIM (0.8989).

This experiment demonstrates that an AI-based denoising method can achieve better results than a traditional adaptive Wiener filter for the tested image and Gaussian noise level.

However, these results are based on one image and one noise setting. Further experiments with different images and noise levels would be needed for a broader comparison.

## 7. MATLAB Functions Used

- `imread()` – Loads the original image.
- `im2double()` – Converts image values to double precision.
- `imnoise()` – Adds Gaussian noise.
- `wiener2()` – Applies adaptive Wiener filtering.
- `denoisingNetwork()` – Loads the pre-trained DnCNN model.
- `denoiseImage()` – Applies AI-based image denoising.
- `immse()` – Calculates mean squared error.
- `psnr()` – Calculates peak signal-to-noise ratio.
- `ssim()` – Calculates structural similarity.

## 8. AI Usage

AI tools were used to help understand MATLAB functions, image denoising concepts, and evaluation metrics. The MATLAB code was run and tested by me, and the results were checked using MATLAB.
