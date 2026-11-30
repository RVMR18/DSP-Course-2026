# Lab 8 – Hybrid Traditional + AI Computer Vision Pipeline

## 1. Objective

The aim of this assignment was to learn how traditional image processing and AI can be used together in a computer vision pipeline.

In this assignment, I used K-Means colour segmentation to prepare the image and a pre-trained SqueezeNet network to classify it.

## 2. Load Image and AI Network

I used the MATLAB sample image `peppers.png` as the input image.

First, I loaded the pre-trained SqueezeNet network. SqueezeNet is a CNN that can classify images into different categories.

The image and network were loaded successfully.

## 3. Traditional Method – K-Means Segmentation

In this section, I used K-Means colour segmentation to divide the image into two colour groups.

The RGB image was converted to Lab colour space. The a* and b* channels were used for colour clustering.

After segmentation, I selected Cluster 2 to create a binary mask. I applied this mask to the original image and changed the pixels outside the mask to black.

This step was used to separate the selected image area before sending it to the AI network.

## 4. AI Method – SqueezeNet Classification

The isolated image was resized to the input size required by SqueezeNet.

Then, I used the `classify()` function to classify the processed image.

The network returned a predicted class and a confidence value.

## 5. Results

The MATLAB script ran successfully and produced the following result.

| Item | Result |
|---|---|
| Input image | `peppers.png` |
| AI network | SqueezeNet |
| Predicted class | Sea slug |
| Confidence | 32.84% |

The model classified the processed image as a sea slug with a confidence of 32.84%.

The prediction was not correct because the input image contained peppers. The confidence was also relatively low.

## 6. Discussion and Conclusion

In this assignment, I combined traditional image processing with AI classification.

K-Means was used to create a segmentation mask, and the processed image was then classified using SqueezeNet.

The AI model did not correctly identify the peppers image. One possible reason is that the segmentation mask may not have selected the peppers correctly. Another possibility is that the pre-trained network had difficulty classifying the processed image.

This assignment helped me understand that combining traditional image processing with AI does not always improve the classification result. The quality of the image preparation and the AI model are both important.

## 7. MATLAB Functions Used

- `imread()` – Loads the image.
- `squeezenet` – Loads the pre-trained AI network.
- `rgb2lab()` – Converts the RGB image to Lab colour space.
- `im2single()` – Converts image data to single precision.
- `imsegkmeans()` – Performs K-Means colour segmentation.
- `repmat()` – Repeats the mask for the RGB channels.
- `imresize()` – Resizes the image for the AI network.
- `classify()` – Classifies the image using SqueezeNet.

## 8. AI Usage

AI tools were used to help me understand MATLAB functions and the concepts of image segmentation and AI classification. I ran and tested the MATLAB code and checked the results myself.
