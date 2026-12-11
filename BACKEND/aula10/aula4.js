const fs = require('node:fs');
const path = require('node:path');

const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json');

function salvarMaquinas(maquinas) { //A função recebe as informações das máquinas que precisam ser salvas
    const jsonTexto = JSON.stringify(maquinas, null, 2); // transforma as informações das maquinas em um texto

    //Gravação das informações no disco 
    fs.writeFileSync(CAMINHO_ARQUIVO, jsonTexto, 'utf-8') //Aqui ele escolhe o arquivo e traduz ele e grava
    console.log("Base de dados atualizada no disco com sucesso");
} 
    //Dados para inicar a gravação 
    const dadosIniciais = [ //Aqui são as informações que gostariamos de gravar
        {id: 1, nome: "Torno CNC", setor: "Usinagem", status: "operacional"},
        {id: 2, nome: "Fresadora Ferramenteira", setor: "Usinagem", status: "manutencao"},
        {id: 3, nome: "Prensa 50T", setor: "Estamparia", status: "operacional"},
    ]   

//Chamar a função
//    salvarMaquinas(dadosIniciais);

module.exports = {
    salvarMaquinas
}
