M2 Choice Coding

This software package contains MATLAB code for analyzing choice-related neuronal population activity recorded from the secondary motor cortex (M2) of mice performing three virtual-reality navigation tasks with different memory demands. The package includes two main analysis modules: cross-temporal support vector machine (SVM) decoding and coding direction (CD) analysis. Example datasets and illustrative analysis results are provided to demonstrate the implementation of these methods.

Repository structure
M2Choice-coding/ ├── SVM/ │ ├── @AcrTemDec/ │ ├── main.m │ ├── IRT.tif │ ├── CRT.tif │ └── DRT.tif ├── CodingDirectionAnalysis/ │ ├── main.m │ ├── MyMean.m │ ├── Unit2Trails.m │ ├── IRT.tif │ ├── CRT.tif │ └── DRT.tif ├── Example Data/ │ ├── IRT.mat │ ├── CRT.mat │ └── DRT.mat └── README.md

Cross-temporal SVM decoding
The SVM folder contains MATLAB code for examining the stability and generalization of choice-related neuronal population representations across different spatial locations along the virtual maze.

A support vector machine (SVM) classifier was trained to discriminate between left and right trials based on neuronal population activity. To examine the generalization of choice representations across spatial locations, the classifier was trained using population activity at one spatial bin and subsequently tested using population activity at other spatial bins.

This procedure was performed across training and testing bins to construct a cross-bin decoding accuracy matrix. The diagonal elements represent decoding performance within the same spatial bin, whereas the off-diagonal elements reflect the generalization of choice-related information across different spatial bins.

The MATLAB class and associated functions used for decoding are contained in the @AcrTemDec folder.

Running the analysis:

Open and run main.m in the SVM folder using the corresponding example dataset provided in the Example Data folder.

Illustrative decoding accuracy matrices for the three behavioral tasks are provided as IRT.tif, CRT.tif, and DRT.tif in the SVM folder.

Coding direction (CD) analysis
The CodingDirectionAnalysis folder contains MATLAB code for constructing choice-related coding directions and characterizing neuronal population dynamics through projection analysis.

Coding directions were constructed using neuronal population activity from correct trials. Correct left and right trials were randomly divided into training and testing subsets. The difference between the mean population activity vectors of left and right training trials was used to construct choice-related coding directions.

Population activity from held-out correct trials and activity from incorrect trials were subsequently projected onto the coding directions. The resulting projection trajectories provide a low-dimensional representation of choice-related neuronal population activity across spatial locations.

This analysis was used to characterize the dynamics of choice representations and examine differences in neuronal population activity between left and right choices under different behavioral conditions.

The main analysis script is main.m. Two auxiliary functions, MyMean.m and Unit2Trails.m, are provided for processing and organizing neuronal activity data.

Running the analysis:

Open and run main.m in the CodingDirectionAnalysis folder using the corresponding example dataset provided in the Example Data folder.

Illustrative CD projection trajectories for correct and incorrect trials in the three behavioral tasks are provided as IRT.tif, CRT.tif, and DRT.tif in the CodingDirectionAnalysis folder.

Example datasets
The Example Data folder contains example datasets from the three behavioral tasks:

IRT.mat: Example dataset from IRT.

CRT.mat: Example dataset from CRT.

DRT.mat: Example dataset from DRT.

These datasets contain neuronal activity and trial-related information used to demonstrate the cross-temporal decoding and coding direction analyses.

The example datasets are provided for illustrating the analytical procedures rather than reproducing all results reported in the associated manuscript.

Software requirements
All analysis code was implemented in MATLAB. The Statistics and Machine Learning Toolbox is required for SVM-based decoding analysis.

Getting started
Download or clone this repository to a local directory.

Open MATLAB and navigate to the corresponding analysis folder.

Ensure that the required MATLAB functions and example datasets are accessible.

Select the example dataset corresponding to the behavioral task of interest.

Run main.m in the selected analysis folder.

Refer to the provided TIFF images for illustrative analysis results.

The two analysis modules can be run separately.

Additional methodological details are provided in the Methods section of the associated manuscript.
