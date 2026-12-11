const busca = require('./aula1') // importa as informações ou funções de outro arquivo Java

function buscarPorId(maquinas, id) { // essa função serve para buscar um id dentro de array
    const encontrada = maquinas.find((m) => m.id === id); // ele compara o ID da maquina com o ID que digitamos para que ela possa ser encontrada.
    return encontrada ?? null; // ele retorna a maquina ou se não encontrar o ID retorna NULO
}

const lista = busca.carregarDados();

//TESTES
const busca1 = buscarPorId(lista, 2);
console.log("Busca ID 2,", busca1 ? busca1.nome: "Maquina nao encontarada.");//Este é para dar certo, antes do ?? (ou) é para que de certo e depois é para qe de errado

const busca2 = buscarPorId(lista, 99);
console.log("Busca ID 99,", busca2 ? busca2.nome: "Maquina nao encontarada."); //é para dar errado e mostrar 'maquina não encontrada'

