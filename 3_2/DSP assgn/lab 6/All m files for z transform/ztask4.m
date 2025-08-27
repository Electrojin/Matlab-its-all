nstage = 3;      % number of individual subsystems

N1 = [1 -1.22346 1];       % numerator of H1(z)
N2 = [1 -0.437833 1];        % numerator of H2(z)
N3 = [1 1 0];            % numerator of H3(z)

D1 = [1 -1.4334509 0.85811];        % denominator of H1(z)
D2 = [1 -1.293601 0.556929];         % denominator of H2(z)
D3 = [1 -0.612159 0];          % denominator of H3(z)

sos = [N1 D1; N2 D2; N3 D3];         % system matrix

[b, a] = sos2tf(sos);                 % The overall system function

[c, p, k] = residuez(b, a);              % partial fraction expansion

% Parallel Realization (assuming no repeated poles)

if length(c) == length(p)
  for i = 1:length(c)
    Ni_parallel = [c(i) 0];      % Numerator for each parallel term
    Di_parallel = [1 -p(i)];       % Denominator for each parallel term
                            % You can then use these Ni_parallel and Di_parallel to implement each term in parallel
    disp(['Parallel term ' num2str(i) ':']);
    disp(['  Numerator: ' num2str(Ni_parallel)]);
    disp(['  Denominator: ' num2str(Di_parallel)]);
  end
  if ~isempty(k)
    disp(['Direct term: ' num2str(k)]);
  end
else
    disp('Error: Repeated poles not handled in this example.');
end
