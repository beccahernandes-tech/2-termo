const fs = require('node:fs'); 
const path = require('node:path'); 

const lista = path.join(__dirname, 'maquinas.json'); 

function carregarDados() {
    if (!fs.existsSync(lista)) return []; // Verifica se o arquivo existe
    const texto = fs.readFileSync(lista, 'utf-8'); 
    if(!texto.trim()) return []; // Verifica se está vazio
    return JSON.parse(texto); // Transforma o JSON em dados
}

function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8'); // Salva os dados no arquivo
}

// Função para excluir máquinas
function removerMaquina(id) {
    const maquinas = carregarDados(); // Carrega as máquinas
    const indice = maquinas.findIndex((m) => m.id === id); // Procura o ID

    if (indice === -1) {
        console.warn(`[AVISO] Nenhuma maquina encontrada com o ID ${id}. Nada a ser removido`); // Exibe um aviso
        return false; // Interrompe a função
    }

    const [maquinaRemovida] = maquinas.splice(indice, 1); // Remove a máquina encontrada

    salvarMaquinas(maquinas); // Salva a lista atualizada
    console.log(`[SUCESSO] Maquina '${maquinaRemovida.nome}' (ID: ${maquinaRemovida.id}) foi excluida`); // Confirma a exclusão
    return true; // Indica sucesso
}

// Testes
console.log("Teste - Removedor Maquina");
removerMaquina(5); // Remove a máquina 5
removerMaquina(999); // Testa um ID inexistente


