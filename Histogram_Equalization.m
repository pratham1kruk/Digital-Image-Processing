%Histogram Equalization Analysis

clc;
clear all;
close all;

% Read Original Image
I = imread('imx.jpg');

%Original Image to Grayscale conversion
Ig = rgb2gray(I);

% HISTOGRAM EQUALIZATION
Ieq = histeq(Ig);

% -------- DISPLAY USING SUBPLOT --------
figure;

% Original Image
subplot(2,2,1);
imshow(Ig);
title('Original Grayscale Image');

% Histogram of Original Image
subplot(2,2,2);
histogram(Ig(:),256);
title('Histogram of Original Image');
xlabel('Intensity Value');
ylabel('Frequency');

% Histogram Equalized Image
subplot(2,2,3);
imshow(Ieq);
title('Histogram Equalized Image');

% Histogram of Equalized Image
subplot(2,2,4);
histogram(Ieq(:),256);
title('Histogram After Equalization');
xlabel('Intensity Value');
ylabel('Frequency');
