const fs = require('node:fs'); // Bibliotecas que importamos para que fazer o codigo
const path = require('node:path');

const lista = path.join(__dirname, 'maquinas.json');

function carregarDados() { //Nessa function o sistema vai procurar as informações das maquinas em (maquinas.json)
    if (!fs.existsSync(lista)) return [];
    const texto = fs.readFileSync(lista, 'utf-8');
    if(!texto.trim()) return [];
    return JSON.parse(texto); 
}
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}

// trecho de atualização (update) ↓
function atualizarStatus (id, novoStatus) { // essa função serve para alterar o status de uma máquina que já está cadastrada no sistema
    const maquinas = carregarDados();
    const maquina = maquinas.find((m) => m.id === id);

    if (!maquina) { //verifica se a maquina foi encontrada
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada`);
        return false; //Ve se uma máquina foi encontrada para continuar
    }
    const statusAnterior = maquina.status;
    maquina.status = novoStatus;

    salvarMaquinas(maquinas); //Grava no disco
    console.log(`[SUCESSO] Maquina ID ${id} alterada: ${statusAnterior} -> '${novoStatus}'`);
    return true;
}

// Teste 
console.log("=== Teste exercicio 6: Atualizar Status ===");
atualizarStatus(2, "operacional"); //Atualiza a maquina ID 2
atualizarStatus(999, "operacional"); //Testa um ID não existente