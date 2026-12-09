%Heather Spence 2015
%Convert folder of .bin files recorded by EAR to .wav files
%Original files remain in folder, new files are saved in same folder
 
clc;
 
%start by asking the user to point to the directory
folder_name = uigetdir;
%change the directory to this folder
cd(folder_name);
%attach "/*.BIN" to the end of the directory for searching for BIN files
folder_name = strcat(folder_name, '\*.BIN');
%get all the .BIN files in that folder
BINFiles = dir(folder_name);
 
fnames={BINFiles.name};
for idfile=1:length(fnames)
    fid=fopen(fnames{idfile});
    w=fread(fid,inf,'int16');
    %SAMPLE RATE: IN HZ EG 64000
    wavwrite(w/max(abs(w)),64000,sprintf('%s.wav',fnames{idfile}));
    %audiowrite(sprintf('%s.wav',fnames{idfile}),w/max(abs(w)),80000);
    fclose(fid)
end
