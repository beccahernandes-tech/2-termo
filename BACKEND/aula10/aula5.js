const fs = require('node:fs');
const path = require('node:path');

const { salvarMaquinas } = require('./aula4');
const lista = path.join(__dirname, 'maquinas.json');

function carregarDados() { // essa função busca e carrega as informações que estão salvas em um arquivo
    if (!fs.existsSync(lista)) { // verifica se o arquivo existe
        return []
    }
    const texto = fs.readFileSync(lista, 'utf-8');
    if (!texto.trim()) {
        return [];
    }
    return JSON.parse(texto);
}

function adicionarMaquinaComValidacao(novaMaquina){
    const maquinas = carregarDados;


//Verificar se existe o mesmo ID:
const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id); // verifica se o ID que estamos tentado cadastrar ja exite se sim ele da erro.

    if (idJaExiste) {
        console.error(`[Erro] Operacao cancelada: Ja existe uma maquina com o ID ${novaMaquina.id}.`)
    }
    maquinas.push(novaMaquina); //puxa as informações de novaMaquina
    salvarMaquinas(maquinas); //salva as informações
    console.log(`[SUCESSO] Maquina '${novaMaquina.nome}' adicionada com sucesso!`);
    return true;

}

//Teste de gravação

adicionarMaquinaComValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"}); 
adicionarMaquinaComValidacao({id: 5, nome: "Guilhotina Hidraulica", setor: "Corte", status: "operacional"})
