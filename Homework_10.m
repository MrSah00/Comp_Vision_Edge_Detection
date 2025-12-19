%% Edge Detection Comparison
clear; close all; clc;
% Load Original Image File
I = imread("4.2.03.tiff");
I_g = im2gray(I);

% Canny edge detection
I_canny = edge(I_g, "canny");

% Sobel edge detection
I_sobel = edge(I_g, "sobel");

% Prewitt edge detection
I_prewitt = edge(I_g, "prewitt");

% Roberts edge detection
I_roberts = edge(I_g, "roberts");

% Displaying the original and edge-detected images
figure;
subplot(2, 3, 1), imshow(I_g), title('Original Image');
subplot(2, 3, 2), imshow(I_canny), title('Canny Edge');
subplot(2, 3, 3), imshow(I_sobel), title('Sobel Edge');
subplot(2, 3, 4), imshow(I_prewitt), title('Prewitt Edge');
subplot(2, 3, 5), imshow(I_roberts), title('Roberts Edge');

% Save image
saveas(gcf, "Edge_detectors.png");
