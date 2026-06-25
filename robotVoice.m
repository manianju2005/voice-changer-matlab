function y = robotVoice(x,Fs)

t = (0:length(x)-1)'/Fs;

fc = 50;

y = x.*cos(2*pi*fc*t);

end