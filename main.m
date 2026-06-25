clc
clear
close all

[x,Fs] = recordVoice();

x = noiseFilter(x,Fs);

while true

fprintf('\n========== VOICE CHANGER ==========\n');
fprintf('1. Robot Voice\n');
fprintf('2. Echo Effect\n');
fprintf('3. Alien Voice\n');
fprintf('4. Telephone Voice\n');
fprintf('5. Deep Voice\n');
fprintf('6. Chipmunk Voice\n');
fprintf('7. Male Voice\n');
fprintf('8. Female Voice\n');
fprintf('9. Play Original Voice\n');
fprintf('10. Record Again\n');
fprintf('0. Exit\n');

choice = input('Enter your choice: ');

switch choice

    case 1
        y = robotVoice(x,Fs);
        disp('Playing Robot Voice...')

    case 2
        y = echoEffect(x,Fs);
        disp('Playing Echo Effect...')

    case 3
        y = alienVoice(x,Fs);
        disp('Playing Alien Voice...')

    case 4
        y = telephoneVoice(x,Fs);
        disp('Playing Telephone Voice...')

    case 5
        y = deepVoice(x);
        disp('Playing Deep Voice...')

    case 6
        y = chipmunkVoice(x);
        disp('Playing Chipmunk Voice...')

    case 7
        y = maleVoice(x);
        disp('Playing Male Voice...')

    case 8
        y = femaleVoice(x);
        disp('Playing Female Voice...')

    case 9
        y = x;
        disp('Playing Original Voice...')

    case 10
        [x,Fs] = recordVoice();
        x = noiseFilter(x,Fs);
        continue

    case 0
        break

    otherwise
        disp('Invalid choice')
        continue

end

sound(y,Fs)
pause(length(y)/Fs + 1)

end