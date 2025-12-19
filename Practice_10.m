%% Edge Detector comparison (Canny vs Prewitt vs Roberts)
I = imread('L01 greatvalley.jpg');
 
BW1 = edge(I,'Canny');
BW2 = edge(I,'Prewitt');
BW3 = edge(I,'Roberts');
 
subplot(2,2,1); imshow(I);title "Original";
subplot(2,2,2); imshow(BW1);title "Canny";
subplot(2,2,3); imshow(BW2);title "Prewitt";
subplot(2,2,4); imshow(BW3);title "Roberts";


%% Contour detection using Active Contour Algorithm
I = imread('L06 sunflower Template.png');
 
subplot(1,3,1); imshow(I);title "Original";
subplot(1,3,2); imshow(I);
r = drawrectangle;
mask = createMask(r);
subplot(1,3,3); imshow(mask);title "Mask";

bw1 = activecontour(I,mask,10);
bw2 = activecontour(I,mask,30);
bw3 = activecontour(I,mask,100);

figure;
subplot(2,2,1); imshow(I);title 'Original';
subplot(2,2,2); imshow(bw1);title 'After 10 Iterations';
subplot(2,2,3); imshow(bw2);title 'After 30 Iterations';
subplot(2,2,4); imshow(bw3);title 'After 100 Iterations';

%% --- Color Edge Detection based on your excerpt's method ---

% Clear workspace and close all figures
clc;
clear;
close all;

% 1. --- Load a sample color image ---
rgbImage = imread('peppers.png');
figure;
imshow(rgbImage);
title('Original Color Image (RGB)');

% --- For Comparison: Show standard (grayscale) edge detection ---
% This is what edge(rgbImage, 'canny') does internally
grayImage = rgb2gray(rgbImage);
grayGradMag = imgradient(grayImage); % Get gradient magnitude

figure;
imshow(grayGradMag, []); % Use [] to autoscale display range
title('Standard Grayscale Gradient Magnitude');

% 2. --- Step 1: Convert to a Perceptual Color Space (L*a*b*) ---
% This separates lightness (L*) from color channels (a* and b*)
labImage = rgb2lab(rgbImage);

% 3. --- Step 2: Compute Gradient "Energy" in Each Channel ---
% We calculate the 2D gradient magnitude for each of the 3 channels

% Get individual channels
L_channel = labImage(:,:,1);
a_channel = labImage(:,:,2);
b_channel = labImage(:,:,3);

% Calculate gradient magnitude (energy) for each
% imgradient() finds the sqrt(Gx^2 + Gy^2) for a 2D plane
grad_L = imgradient(L_channel);
grad_a = imgradient(a_channel);
grad_b = imgradient(b_channel);

% 4. --- Step 3: Sum (Combine) the Energies ---
% We combine the three separate gradients into one final magnitude.
% A common way to do this is the Euclidean norm (root sum of squares).
colorGradMag = sqrt(grad_L.^2 + grad_a.^2 + grad_b.^2);

% 5. --- Display the Final Color Edge Result ---
figure;
imshow(colorGradMag, []); % Use [] to autoscale display range
title('Combined Color Gradient Magnitude (L*a*b*)');