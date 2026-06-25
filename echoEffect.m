function y=echoEffect(x,Fs)

delay=0.3;

D=round(delay*Fs);

echo=[zeros(D,1);x(1:end-D)];

y=x+0.5*echo;

end