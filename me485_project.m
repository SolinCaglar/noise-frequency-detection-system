%% this code shows me the values of my sound files and creates a graph to 
% identify the audio frequency
clc
clear all
close all
 %% these are my parameters
[audio_in,sample_frequency]=audioread('a_harmonic_minor.mp3'); %changing the sound name
mm=[];
frequency_list=[];
sample_time=1/sample_frequency;
t=(1:6000)*sample_time;
N=length(t);

%% assigning notes their frequency values so the graph can be written
note_names=['C0','G1','G2','D3','G3','B3','D4','F4','G4','A4','B4', 'C5','B5', 'E6' 'D7'];
note_frequency=[16 49 98 146 196 246 293 349 390 441 493 522 987 1323 2349];

%% fourier transform values
for(k=1:N)
    for(n=1:N)
        y1(n)=audio_in(n).*exp(-1i*2*pi*((-N/2)+n-1)*((-N/2)+k-1)/N);
    end 
    mm=[mm sum(y1)];
end

%% these help graph the fourier spectrum of the audio files
f=sample_frequency.*(-N/2:N/2-1)/N;
figure
grid on
y=2*abs(mm)/N;
plot(f,y,'r','lineWidth',2);
title('Musical Spectum')
xlabel('Frequency')
ylabel('Amplitude')

%% finds the max amplitude of the 1st note
amplitude_array=2*abs(mm)/N;
maximum_amplitude=max(amplitude_array);
txt0=['1st Maximum Amplitude is : ',num2str(maximum_amplitude)];
disp(txt0)
dominant_frequency=round(f(y==max(amplitude_array)));
txt1=['1st Dominant Frequency is : ',num2str(dominant_frequency(1,2)),' Hz'];
disp(txt1)
frequency_list=[frequency_list dominant_frequency(1,2)];

%% identify note 1
pos=find(note_frequency==dominant_frequency(1,2));
numm=note_names(pos*2);
alphabett=note_names(pos*2-1);
name=['Note Name = ',alphabett,numm];
disp(name)
%% 2nd note identification 
amplitude_array_sorted = unique(amplitude_array);
maximum_amplitude2 = amplitude_array_sorted(1,end-1);
txt2=['2nd Maximum Amplitude is : ',num2str(maximum_amplitude2)];
disp(txt2)
dominant_frequency2=round(f(y==maximum_amplitude2));
txt3=['2nd Dominant Frequency is : ',num2str(dominant_frequency2(1,2)),' Hz'];
disp(txt3)
frequency_list=[frequency_list dominant_frequency2(1,2)];

pos=find(note_frequency==dominant_frequency2(1,2));
numm=note_names(pos*2);
alphabett=note_names(pos*2-1);
name=['Note Name = ',alphabett,numm];
disp(name)
%% 3rd note identification
amplitude_array_sorted = unique(amplitude_array);
maximum_amplitude3 = amplitude_array_sorted(1,end-2);
txt4=['3rd Maximum Amplitude is : ',num2str(maximum_amplitude3)];
disp(txt4)
dominant_frequency3=round(f(y==maximum_amplitude3));
txt5=['3rd Dominant Frequency is : ',num2str(dominant_frequency3(1,2)),' Hz'];
disp(txt5)
frequency_list=[frequency_list dominant_frequency3(1,2)];

pos=find(note_frequency==dominant_frequency3(1,2));
numm=note_names(pos*2);
alphabett=note_names(pos*2-1);
name=['Note Name = ',alphabett,numm];
disp(name)

%% 4th note identification
amplitude_array_sorted = unique(amplitude_array);
maximum_amplitude4 = amplitude_array_sorted(1,end-3);
txt6=['4th Maximum Amplitude is : ',num2str(maximum_amplitude4)];
disp(txt6)
dominant_frequency4=round(f(y==maximum_amplitude4));
txt7=['4th Dominant Frequency is : ',num2str(dominant_frequency4(1,2)),' Hz'];
disp(txt7)
frequency_list=[frequency_list dominant_frequency4(1,2)];

pos=find(note_frequency==dominant_frequency4(1,2));
numm=note_names(pos*2);
alphabett=note_names(pos*2-1);
name=['Note Name = ',alphabett,numm];
disp(name)

%% 5th note identification
amplitude_array_sorted = unique(amplitude_array);
maximum_amplitude5 = amplitude_array_sorted(1,end-4);
txt8=['5th Maximum Amplitude is : ',num2str(maximum_amplitude5)];
disp(txt8)
dominant_frequency5=round(f(y==maximum_amplitude5));
txt9=['5th Dominant Frequency is : ',num2str(dominant_frequency5(1,2)),' Hz'];
disp(txt9)
frequency_list=[frequency_list dominant_frequency5(1,2)];

pos=find(note_frequency==dominant_frequency5(1,2));
numm=note_names(pos*2);
alphabett=note_names(pos*2-1);
name=['Note Name = ',alphabett,numm];
disp(name)
