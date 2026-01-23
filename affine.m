clc;
clear;
close all;

%% Read input image
img_color = imread('george.jpg');

%% Display original image
figure;
imshow(img_color);
title('Original Image');

%% Convert to grayscale
if size(img_color,3) == 3
    img_gray = rgb2gray(img_color);
else
    img_gray = img_color;
end

%% Display grayscale image
figure;
imshow(img_gray);
title('Grayscale Image');

img = double(img_gray);
[rows, cols] = size(img);

%% -------- User Inputs --------
sx  = input('Enter horizontal scaling factor: ');
sy  = input('Enter vertical scaling factor: ');
ang = input('Enter rotation angle (degrees): ');
tx  = input('Enter horizontal translation: ');
ty  = input('Enter vertical translation: ');
shx = input('Enter horizontal shear factor: ');
shy = input('Enter vertical shear factor: ');

%% Convert angle to radians
ang = ang * pi / 180;

%% -------- Transformation Matrices --------
S = [ sx   0    0;
      0    sy   0;
      0    0    1 ];

R = [ cos(ang)  -sin(ang)  0;
      sin(ang)   cos(ang)  0;
      0          0         1 ];

Sh = [ 1    shx   0;
       shy  1     0;
       0    0     1 ];

T = [ 1   0   tx;
      0   1   ty;
      0   0   1 ];

%% Combined affine transformation
A = T * Sh * R * S;
Ainv = inv(A);

%% Output image initialization
out = zeros(rows, cols);

%% -------- Inverse Mapping --------
for i = 1:rows
    for j = 1:cols
        
        src = Ainv * [j; i; 1];
        x = round(src(1));
        y = round(src(2));
        
        if x >= 1 && x <= cols && y >= 1 && y <= rows
            out(i,j) = img(y,x);
        end
    end
end

%% Display affine transformed image
figure;
imshow(uint8(out));
title('Affine Transformed Image');
