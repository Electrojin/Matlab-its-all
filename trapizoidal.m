a=-1;
b=1;
h=0.01;
x=a:h:b;
n=length(x);
f=(1+x.^2).^-1;
s=0;

for i=1:length(x)
    if ((i==1) || (i==n))
        s=s+f(i);
    elseif (mod(i,2)==0)
        s=s+4*f(i);
    else
        s=s+2*f(i);
    end
end
I=(h/3)*s;
disp (I)
