# Exemplos de Código com Destaque de Sintaxe

Aqui estão alguns exemplos de código em diferentes linguagens de programação com destaque de sintaxe:

## Python

```python
def fibonacci(n):
    """Gera os primeiros n números da sequência de Fibonacci."""
    if n <= 0:
        return []
    elif n == 1:
        return [0]
    elif n == 2:
        return [0, 1]
    else:
        fib_seq = [0, 1]
        for i in range(2, n):
            next_fib = fib_seq[i-1] + fib_seq[i-2]
            fib_seq.append(next_fib)
        return fib_seq

# Exemplo de uso
print(fibonacci(10))
```

## JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n === 0 || n === 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

// Exemplo de uso
console.log(factorial(5)); // Saída: 120
```

## Java

```java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Olá, Mundo!");
    }
}
```

## C++

```cpp
#include <iostream>
using namespace std;

int main() {
    cout << "Olá, Mundo!" << endl;
    return 0;
}
```

## HTML

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo HTML</title>
</head>
<body>
    <h1>Olá, Mundo!</h1>
    <p>Este é um exemplo de código HTML.</p>
</body>
</html>
```

## CSS

```css
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
    background-color: #f0f0f0;
}

h1 {
    color: #333;
    text-align: center;
}
```

## Ruby

```ruby
# Função para verificar se um número é par
def even?(number)
  number % 2 == 0
end

# Exemplo de uso
puts even?(4)  # Saída: true
puts even?(7)  # Saída: false
```

## Go

```go
package main

import "fmt"

func main() {
    fmt.Println("Olá, Mundo!")
}
```