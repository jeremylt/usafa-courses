% Set Up
clear
clc

% Load Data
Data = importdata('Test1.txt');
% Change between Test1.txt and Test2.txt to see different examples
% Test1 works well and Test2 does not

% Plot
figure(1)
plot(Data)
axis([0,1023, min(Data), max(Data)])

% Transform Data
TransfData = fft(Data);

% Plot
figure(2)
plot(real(TransfData))
axis([0,1023, min(TransfData), max(TransfData)])

% Denoise
for i = 1 : size(TransfData),
   if TransfData(i) < 0.75*std(TransfData),
       TransfData(i) = 0;
   end
end

% Plot
figure(3)
plot(real(TransfData))
axis([0,1023, min(TransfData), max(TransfData)])

% Back Transform
BackData = ifft(TransfData);

% Plot
figure(4)
plot(real(BackData))
axis([0,1023, min(BackData), max(BackData)])