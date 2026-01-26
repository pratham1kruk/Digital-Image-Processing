%Wavelet Transform (as Edge detection , as compression)
I = imread('cameraman.tif');  % Built-in grayscale image

% Performing wavelet transform using 'haar' wavelet
[CA, CH, CV, CD] = dwt2(I, 'haar');

% Results : original image + components + reconstruction
figure;

subplot(2,3,1);
imshow(I);
title('Original Image');

subplot(2,3,2);
imshow(uint8(CA));
title('Approximation (CA)');

subplot(2,3,3);
imshow(uint8(CH));
title('Horizontal Detail (CH)');

subplot(2,3,5);
imshow(uint8(CV));
title('Vertical Detail (CV)');

subplot(2,3,6);
imshow(uint8(CD));
title('Diagonal Detail (CD)');

% Reconstruct image from wavelet coefficients
I_rec = idwt2(CA, CH, CV, CD, 'haar');

subplot(2,3,4);
imshow(uint8(I_rec));
title('Reconstructed Image');
