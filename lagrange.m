function lagrange(path,nodes,pathName)
% path - matrix with 2 rows, 1st row is distance, 2nd row is altitude
% nodes - vector of nodes indices

XX = path(:,1);
YY = path(:,2);
x = XX(nodes);
y = YY(nodes);
a = zeros(size(nodes));

for i = 1:length(x)
    r = [];
    div = 1;
    for j = 1:length(x)
        if x(j) ~= x(i)
            r(end+1) = x(j);
            div = div * (x(i) - x(j));
        end
    end
    r = poly(r) ./ div .* y(i);
    a = a + r;
end

% plot original path
plot(XX,YY, "Color",[0,1,0])
hold on

%plot interpolation nodes
scatter(x,y,10,"red","filled");
hold on

% plot lagrange
t = linspace(0, XX(end));
plot(t,polyval(a,t))
hold off

title(pathName + " Lagrange "+length(nodes)+" węzłów", Interpreter="none")
xlabel("Odległość[m]")
ylabel("Wysokość[m]")
legend("Trasa orginalna", "Węzły interpolacji", "Trasa przybliżona","Location", "eastoutside")

% saveas(gcf,"plots\"+name,'png')
    
end