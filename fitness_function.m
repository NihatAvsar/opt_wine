function f = fitness_function(x,X,y)

pred = X * x';

error = pred - y;

f = mean(error.^2);

end