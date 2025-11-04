-module(power_function).
-export([power/2]).

% Recursive function to calculate power
% Base cases: anything to the power of 0 is 1
power(_, 0) -> 1;
% When exponent is 1, return the base
power(Base, 1) -> Base;
% When exponent is positive, recursively multiply
power(Base, Exponent) when Exponent > 1 ->
    Base * power(Base, Exponent - 1);
% When exponent is negative, calculate positive power and return reciprocal
power(Base, Exponent) when Exponent < 0 ->
    1 / power(Base, -Exponent).