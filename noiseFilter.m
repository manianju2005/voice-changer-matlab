function y=noiseFilter(x,Fs)

Fc=4000;

[b,a]=butter(4,Fc/(Fs/2),'low');

y=filtfilt(b,a,x);

end