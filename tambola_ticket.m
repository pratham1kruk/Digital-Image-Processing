%tambola ticket generation with user input
function tambola_ticket()
    k = 1;
    AB = round(rand(3,9));   % 3x9 matrix with 0s and 1s
    BB = randperm(90);        % random permutation of numbers 1 to z
    
    for i = 1:3
        for j = 1:9
            if AB(i,j) == 1
                AB(i,j) = BB(k);
                k = k + 1;
            end
        end
    end
    
    disp(AB);
end
