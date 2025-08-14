
function Text_to_Speech(myText,rate)

NET.addAssembly('System.Speech');

mySpeaker = System.Speech.Synthesis.SpeechSynthesizer;
mySpeaker.Rate = rate;   %Speed
mySpeaker.Volume = 100;  %Volume level
Speak(mySpeaker, myText);