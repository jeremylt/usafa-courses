# --------------------------------------------------
# Title: FFT.py
# Date: 28 Oct 2014
# Author: Jeremy L Thompson
# Purpose: Impliment FFT and Inverse FFT
# --------------------------------------------------

import matplotlib.pyplot as plt
import matplotlib as matplotlib
import numpy as np

# -------- Helper Functions --------

# ----Load Data----

def LoadData():

    # Get Filename
    filename = raw_input('Please enter the filename: ')

    # Read data into a matrix
    TempArray = []

    try:
        f = open(filename, 'r')
    except IOError:
        print '\nFile Not Found\n'
        return []

    i = 0

    for val in f.readlines():
        number = val.strip()
        TempArray.append(val)

    Data = [float(i) for i in TempArray]

    Data = np.array(Data)

    print '\nFile Loaded\n'

    return Data


# ---- Plot Data ----

def PlotData():

    # Set Up Plot

    DataLen = len(Data)

    plt.title('Untransformed Data',  fontsize = 22)

    plt.plot(range(DataLen), Data, 'b', lw = 2, label = 'Noisy Data')

    plt.xlim(0, DataLen - 1)

    plt.legend().get_frame().set_alpha(0.5)

    plt.show()


# ---- Plot Transformed Data ----

def PlotTransformedData():

    # Set Up Plot

    DataLen = len(FTData)

    plt.title('Transformed Data',  fontsize = 22)

    plt.plot(range(DataLen), np.real(FTData), 'b', lw = 2, label = 'Noisy Data')

    plt.xlim(0, DataLen - 1)

    plt.legend().get_frame().set_alpha(0.5)

    plt.show()


# ---- Plot Smoothed Data ----

def PlotSmoothedData():

    # Set Up Plot

    DataLen = len(Data)

    plt.title('Noisy Data vs Smoothed Data',  fontsize = 22)

    Noise = FFTFilterData - Data

    plt.plot(range(DataLen), Data, 'b', lw = 2, label = 'Noisy Data')
    plt.plot(range(DataLen), FFTFilterData, 'r', lw = 2, label = 'Denoised Data')
    plt.plot(range(DataLen), Noise, 'c', lw = 2, label = 'Residuals')

    plt.xlim(0, DataLen - 1)

    plt.legend().get_frame().set_alpha(0.5)

    plt.show()


# -------- FFT Functions --------

# ---- Slow DFT ----

def SFT(x):
    N = len(x)
    n = np.arange(N)
    k = n.reshape((N, 1))

    coeffs = np.exp(-2j*np.pi*k*n/N)

    return np.dot(coeffs, x)


# ---- Fast DFT ----

def FFT(x):
    N = len(x)

    if N % 2 > 0 or N <= 32:
        return SFT(x)
    else:
        X_even = FFT(x[ : : 2])
        X_odd = FFT(x[1 : : 2])
        factor = np.exp(-2j*np.pi*np.arange(N)/N)

        return np.concatenate([X_even + factor[ : N/2]*X_odd, X_even + factor[N/2 : ]*X_odd])


# ---- Slow iDFT ----

def iSFT(x):
    N = len(x)
    n = np.arange(N)
    k = n.reshape((N, 1))

    coeffs = np.exp(2j*np.pi*k*n/N)

    return np.dot(coeffs, x)


# ---- Fast iDFT ----

def iFFT(x, initial):
    N = len(x)

    if N % 2 > 0 or N <= 32:
        output = iSFT(x)
    else:
        X_even = iFFT(x[ : : 2], False)
        X_odd = iFFT(x[1 : : 2], False)
        factor = np.exp(2j*np.pi*np.arange(N)/N)

        output = np.concatenate([X_even + factor[ : N/2]*X_odd, X_even + factor[N/2 : ]*X_odd])

    if initial == True:
        output /= N
        return output
    else:
        return output


# -------- FFT Filter --------

# ---- Load Data ----

Data = LoadData()


# ---- Plot Data ----

print '\nWaiting for user to close the plot...\n'
PlotData()


# ---- Set Up FFT Filter ----

datamean = np.average(Data)

DataLen = len(Data)

Data -= datamean


# ---- FFT Data ----

FTData = FFT(Data)


# ---- Plot FFT Data ----

print '\nWaiting for user to close the plot...\n'
PlotTransformedData()


# ---- Cutoff Factor ----

cutofffactor = float(raw_input('Please enter the hard threshold factor (positive number): '))


# ---- Smooth Data ----

hardcut = cutofffactor*np.std(FTData)

for i in range(DataLen):
    if np.abs(FTData[i]) < hardcut:
        FTData[i] = 0


# ---- Plot Smoothed FFT Data ----

print '\nWaiting for user to close the plot...\n'
PlotTransformedData()


# ---- Inverse FFT Data ----

FFTFilterData = np.real(iFFT(FTData, True))


# ---- Plot Smooth Data ----

Data += datamean
FFTFilterData += datamean

print '\nWaiting for user to close the plot...\n'
PlotSmoothedData()
