function [x,Fs]=recordVoice()

Fs=44100;
duration=5;

recObj=audiorecorder(Fs,16,1);

disp("Speak now")

recordblocking(recObj,duration)

disp("Recording Complete")

x=getaudiodata(recObj);

end