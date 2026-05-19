% Maksym Nowak 188751
clc
clear all
close all

name = "chelm";
% name = "genoa_rapallo";
% name = "obiadek";
% name = "ostrowa";

load(name + ".mat")
node_count = 40;

% even node distribution
nodes = floor(linspace(1,length(path(:,1)),node_count));

% random unique node distribution
% nodes = [];
% for i = 1:node_count
%     while true
%         r = randi(length(path(:,1)));
%         if ~ismember(r,nodes)
%             nodes(end+1) = r;
%             break;
%         end
%     end
% end
% nodes = sort(nodes);

% lagrange(path,nodes,name);

spline(path,nodes,name);