clc;
close all;
clear all;

datax=[0:10];
datay=sin(datax);

x=[1:0.25:8];

for k=1:length(x)
    s=0
    for i=1:length(datax)
        co=1;
        for j=1:length(datax)
       if i~=j
           co=co*(x(k)-datax(j))/(datax(i)-datax(j));
        end
    end
    s=s+co*datay(i);
    end
y(k)=s;
end

plot(datax,datay);
hold on 
plot (x,y,'o');