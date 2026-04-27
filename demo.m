clear; close all; clc;

%==========================================================================
% MATLAB code accompanying the submitted manuscript:
% "Dynamic Regional Extremum Intensity Prior with Optimized Fuzzy Entropy Clustering for Enhanced Image Deblurring"
% Submitted to: [Machine Vision and Applications]
% Current status: Under review
%
% For non-blind deblurring, we mainly adopted the method of Pan et al[1].
% [1]J. Pan, Z. Hu, Z. Su, and M.-H. Yang, Deblurring Text Images via L0-Regularized Intensity and Gradient Prior. CVPR 2014.
%
% Repository:
% https://github.com/LX-gIT7/image_deblurring  
%
% Contact:
% bin_xu@outlook.com
%
%==========================================================================

addpath(genpath('cho_code'));
addpath(genpath('image_segmentation'));
addpath(genpath('whyte_code'));
%
opts.prescale = 1; % downsampling
opts.xk_iter = 5;  % the iterations
opts.k_thresh = 20;
opts.gamma_correct = 1.0;
cluster=10;patch_size=80;splitnum=2;
saturation = 0;
lambda = 0.1; lambda_grad = 4e-3;
lambda_tv = 0.0015; lambda_l0 = 1e-3; weight_ring = 0; % lambda_tv, lambda_l0, weight_ring are not used in kernel estimation.
%%----------------------------%%
filename='yourimage.jpg';
opts.kernel_size =121;        
%When you obtain such an incorrect result, please re-try to deblur with a slightly changed parameters.
%%----------------------------%%
y = imread(filename);
if size(y,3)==3
    yg = im2double(rgb2gray(y));
else
    yg = im2double(y);
end
[kernel, interim_latent] = blind_deconv(yg, lambda, lambda_grad, opts,patch_size,cluster,splitnum);

y = im2double(y);
Latent = ringing_artifacts_removal(y, kernel, lambda_tv, lambda_l0, weight_ring);
k = kernel/max(kernel(:));

figure; imshow(Latent);title('result');
imwrite(Latent, 'result.png');
imwrite(k, 'result_kernel.png');
