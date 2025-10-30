-module(power_calc).
-export([power/2]).

% Base case: any number to the power of 0 is 1
power(_, 0) -> 1;
% Base case: 0 to any positive power is 0
power(0, _) -> 0;
% Recursive case for positive exponents
power(Base, Exp) when Exp > 0 ->
    Base * power(Base, Exp - 1);
% Recursive case for negative exponents
power(Base, Exp) when Exp < 0 ->
    1 / power(Base, -Exp).