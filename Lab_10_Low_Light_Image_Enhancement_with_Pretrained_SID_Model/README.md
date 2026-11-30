# Lab 10 – Low-Light Image Enhancement

## Objective
The objective of this lab was to test a pretrained deep learning model for enhancing low-light images using MATLAB.

## Image Processing
I used the provided `Example_03.png` image as the input image.

The MATLAB script performs the following steps:

1. Loads the original RGB image.
2. Reduces the image brightness to simulate low-light conditions.
3. Adds Gaussian noise to the dark image.
4. Converts the image to grayscale and prepares the input for the pretrained network.
5. Uses the pretrained SID model to enhance the low-light image.
6. Displays the original, low-light and enhanced images for comparison.

## My Modification
In the original code, the `darkFactor` value was set to `0.03`.

I tested different values, including `0.03`, `0.10` and `0.15`. I noticed that increasing this value made the simulated low-light image brighter, and the enhanced result also became brighter.

For my final version, I changed the value to:

```matlab
darkFactor = 0.15;
```

This was a small change to the original code. It helped me compare how different low-light input levels affected the network output.

## Results
The pretrained SID model improved the visibility of the simulated low-light image. However, the enhanced image was not as clear as the original image.

The comparison showed three different results:

- Original image – clearest image.
- Enhanced image – improved visibility compared with the low-light image.
- Low-light image – darkest image with added noise.

## Conclusion
In this lab, I learned how a pretrained deep learning model can be used for low-light image enhancement. I also tested how changing the `darkFactor` value affects the input image and the final network output.

## AI Usage
AI was used to help understand the MATLAB code and explain the image enhancement process. I ran the code and tested the different `darkFactor` values myself.
