MATLAB code for [Dynamic Regional Extremum Intensity Prior with Optimized Fuzzy Entropy Clustering for Enhanced Image Deblurring]

This repository contains the MATLAB implementation of the deblurring method used in our manuscript submitted to **[Machine Vision and Applications]**.
------------------------
Authors: Xin Li, Bo Zhang, Hongyu Li, Tong Zhou, Jiangwen Tang, Qishi Hu, Haonan Zhang, Bin Xu, Kai Liu
Affiliation: The School of Mechanical Engineering, Sichuan University.
Journal: Under review (submitted to [Machine Vision and Applications])  
Repository: https://github.com/LX-gIT7/image_deblurring  
------------------------


Status
----------------
Under review


How to use
----------------
The code is tested in MATLAB 2024a(64bit) under the MS Windows 10 64bit version with the 11th Intel Core i7-11700 CPU and 32 GB RAM.

1. unpack the package
2. include code/subdirectory in your Matlab path
3. Run "demo.m" to try the examples included in this package.


Non-blind deconvolution
---------------
Our code is designed for blind deblurring, ultimately obtaining the blur kernel. For the final non-blind deblurring, we adopt the non-blind deblurring method of Pan et al[1]. to obtain the deblurred image, while also ensuring fairness in the comparison of different methods.
[1] J. Pan, Z. Hu, Z. Su, and M.-H. Yang, Deblurring Text Images via L0-Regularized Intensity and Gradient Prior. CVPR 2014.


Contact
---------------
If you have any suggestions or questions, please contact:
Bin Xu 
e-mail: bin_xu@outlook.com
