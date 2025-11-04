// Script para manipular o DOM e alterar o texto de um elemento
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        console.log(`Texto do elemento ${elementId} alterado para: ${newText}`);
    } else {
        console.error(`Elemento com ID ${elementId} não encontrado!`);
    }
}

// Exemplo de uso:
// changeElementText('meuElemento', 'Novo texto definido pelo script');

// Função para gerar um ID aleatório para demonstração
function generateRandomId() {
    return 'element_' + Math.random().toString(36).substring(2, 10);
}

// Função para criar e manipular um elemento aleatoriamente
function createAndManipulateRandomElement() {
    // Cria um novo elemento
    const newElement = document.createElement('div');
    newElement.id = generateRandomId();
    newElement.textContent = 'Texto original';
    
    // Adiciona ao body
    document.body.appendChild(newElement);
    
    // Altera o texto após um curto intervalo
    setTimeout(() => {
        changeElementText(newElement.id, 'Texto alterado por função!');
    }, 1000);
}

// Exporta as funções para uso em outros lugares, se necessário
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { changeElementText, generateRandomId, createAndManipulateRandomElement };
}