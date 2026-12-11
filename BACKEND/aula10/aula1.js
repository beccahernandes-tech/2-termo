const fs = require('node:fs'); // importando bibliotecas 
const path = require("node:path");

const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json'); // esse comando serve para achar o arquivo JSON

function carregarDados() { // essa função serve para ver se há alguma informação dento do arquivo, vendo se está vazio ou não
    try{
       if(!fs.existsSync(CAMINHO_ARQUIVO)){
        console.warn("aviso: 'maquinas.json' naso encontrado. Iniciando lista vazia.");
        return[];
        } 
        const texto = fs.readFileSync
        (CAMINHO_ARQUIVO, 'utf-8' );// O UTF-8 codifica pra portugues//

        if(!texto.trim()) { // Nessa parte vemos que o trim serve para cortar as partes vazias do código, ou seja, ele corta espações vazios facilitando o desenvolver do codigo.
            return [];
        }
        return JSON.parse(texto); //retorna o texto do arquivo
    } catch (erro) { // capitura possiveis erros, facilitando possiveis correções
        console.error("Erro critico ao carregar dados:", erro.message); 
        return [];
    }
}

const dados = carregarDados();
console.log("Maquinas carregadas com sucesso:", dados.length); // armazena o array dentro de uma variavel para que ela possa ser chamada e contada no length.

module.exports = { //exporta a função para ser utilizada em outro arquivo Java.
    carregarDados,
}

