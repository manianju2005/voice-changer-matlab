function y=telephoneVoice(x,Fs)

[b,a]=butter(4,[300 3400]/(Fs/2));

y=filtfilt(b,a,x);

end