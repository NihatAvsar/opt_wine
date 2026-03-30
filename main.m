clc;
clear;
close all;

%%
data = readtable('WineQT.csv');

X = table2array(data(:,1:11)); 
y = table2array(data(:,12)); 

lb = min(X);
ub = max(X);

nVar = 11;          
pop_size = 50;      

population = init_population(pop_size,nVar,lb,ub);

global bestFitnessHistory
bestFitnessHistory = [];

opts = optimoptions('ga',...
    'PopulationSize',pop_size,...
    'InitialPopulationMatrix',population,...
    'MaxGenerations',100,...
    'Display','iter',...
    'OutputFcn',@gaoutfun);

[x_best,fval] = ga(@(x) fitness_function(x,X,y),...
                    nVar,[],[],[],[],lb,ub,[],opts);

disp('Best Solution:')
disp(x_best)

disp('Best Fitness:')
disp(fval)

y_pred = X * x_best';

figure
plot(bestFitnessHistory,'LineWidth',2)
xlabel('Generation')
ylabel('Best Fitness')
title('GA Convergence Curve')
grid on

figure
scatter(population(:,1),population(:,2),'filled')
xlabel('Feature 1')
ylabel('Feature 2')
title('Initial Population Distribution')
grid on

figure
scatter(y,y_pred,'filled')
xlabel('Actual Quality')
ylabel('Predicted Quality')
title('Actual vs Predicted Quality')
grid on
refline(1,0)