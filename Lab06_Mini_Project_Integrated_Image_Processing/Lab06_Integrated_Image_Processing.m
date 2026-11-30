clear; clc; close all;

I = imread('mountain_landscape.jpg');

figure;
imshow(I);
title('My Selected Mountain Landscape');

I = im2double(rgb2gray(I));

I_filt = medfilt2(I,[3 3]);

figure;
imshowpair(I,I_filt,'montage');
title('Original Grayscale | Median Filtered');

I_enh = imadjust(I_filt,[0.2 0.8],[0 1]);

figure;
imshowpair(I_filt,I_enh,'montage');
title('Median Filtered | Contrast Enhanced');

edges = edge(I_enh,'Canny',[0.1 0.25]);

figure;
imshow(edges);
title('Canny Edge Detection');

F = fftshift(fft2(I_enh));

[M,N] = size(F);

[u,v] = meshgrid((-floor(N/2)):(ceil(N/2)-1), ...
    (-floor(M/2)):(ceil(M/2)-1));

H = double(sqrt(u.^2+v.^2)<60);

I_lp = real(ifft2(ifftshift(F.*H)));

figure;
imshow(I_lp,[]);
title('Frequency Domain Low-Pass Filtered Image');

figure;

montage({I, I_filt, I_enh, edges, I_lp}, 'Size', [1 5]);

title('Original | Denoised | Enhanced | Edges | LP result');

