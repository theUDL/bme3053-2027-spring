function x = fn1(y)

x = fn2(y + 2);
disp([x,y]);

end

function x = fn2(y)

x = y^2;
disp([x,y]);

end
