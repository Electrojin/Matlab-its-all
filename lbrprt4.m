clc;
close all;
clear all;

datax=[0:10];
datay=sin(datax);

x=[1:0.25:8];

for j=1:length(x)
    for i=1:length(datax)-1
        if x(j)>=datax(i)&& x(j)<=datax(i+1)
            x1=datax(i);
            x2=datax(i+1);
            y1=datay(i);
            y2=datay(i+1);
        end
    end
    y(j)=(x(j)-x2)*y1/(x1-x2)+(x(j)-x1)*y2/(x2-x1);
end
plot(datax,datay);
hold on 
plot (x,y,'o');