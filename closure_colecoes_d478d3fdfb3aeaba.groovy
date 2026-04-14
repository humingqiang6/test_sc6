// Closure em Groovy para manipular coleções

// Define um closure que recebe uma coleção e aplica operações
def manipularColecao = { colecao ->
    println "Coleção original: ${colecao}"
    
    // Filtra elementos maiores que 5
    def filtrados = colecao.findAll { it > 5 }
    println "Elementos maiores que 5: ${filtrados}"
    
    // Transforma cada elemento multiplicando por 2
    def transformados = colecao.collect { it * 2 }
    println "Elementos transformados (x2): ${transformados}"
    
    // Calcula a soma de todos os elementos
    def soma = colecao.sum()
    println "Soma dos elementos: ${soma}"
    
    // Retorna um mapa com os resultados
    return [
        original: colecao,
        filtrados: filtrados,
        transformados: transformados,
        soma: soma
    ]
}

// Exemplo de uso com uma lista de números
def numeros = [1, 3, 5, 7, 9, 10]
def resultado = manipularColecao(numeros)

println "\n=== Resultado Final ==="
println resultado

// Exemplo com outra coleção
def letras = ['a', 'b', 'c', 'd', 'e']
def letrasMaiusculas = letras.collect { it.toUpperCase() }
println "\nLetras em maiúsculo: ${letrasMaiusculas}"

// Closure para filtrar strings por tamanho
def filtrarPorTamanho = { colecao, tamanhoMinimo ->
    colecao.findAll { it.length() >= tamanhoMinimo }
}

def palavrasLongas = filtrarPorTamanho(letras, 2)
println "Palavras com 2 ou mais caracteres: ${palavrasLongas}"
