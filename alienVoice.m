function y = alienVoice(x,Fs)

t = (0:length(x)-1)'/Fs;

y = x.*sin(2*pi*100*t);

end