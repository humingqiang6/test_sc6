// Script para criar um arquivo com nome aleatório contendo código de manipulação do DOM
const fs = require('fs');
const path = require('path');

// Código de manipulação do DOM
const domManipulationCode = `// Script para manipular o DOM e alterar o texto de um elemento
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        console.log(\`Texto do elemento \${elementId} alterado para: \${newText}\`);
    } else {
        console.error(\`Elemento com ID \${elementId} não encontrado!\`);
    }
}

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
`;

// Função para gerar nome de arquivo aleatório
function generateRandomFilename(extension = '.js') {
    const randomString = Math.random().toString(36).substring(2, 12); // 10 caracteres aleatórios
    return `dom-script-${randomString}${extension}`;
}

// Gera um nome de arquivo aleatório
const randomFilename = generateRandomFilename();

// Caminho completo do arquivo
const filePath = path.join(__dirname, randomFilename);

// Escreve o conteúdo no arquivo
fs.writeFileSync(filePath, domManipulationCode);

console.log(`Script de manipulação do DOM salvo em: ${filePath}`);

// Exporta as funções principais
module.exports = {
    changeElementText: (elementId, newText) => {
        const element = document.getElementById(elementId);
        if (element) {
            element.textContent = newText;
            console.log(`Texto do elemento ${elementId} alterado para: ${newText}`);
        } else {
            console.error(`Elemento com ID ${elementId} não encontrado!`);
        }
    },
    generateRandomFilename
};