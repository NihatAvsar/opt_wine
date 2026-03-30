function population = init_population(pop_size,nVar,lb,ub)

population = zeros(pop_size,nVar);

for i = 1:pop_size
    
    rand_vector = rand(1,nVar);
    
    population(i,:) = lb + rand_vector .* (ub - lb);
    
end

end