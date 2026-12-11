const { carregarDados } = require("./aula1");

function gerarRelatorioStatus(maquinas) { // Nessa função o sistema vai mostrar um relatorio das maquinas, que foram filtradas pelo status mostrando as informações: nome e ID
    console.log("==== RELATORIO DO SUPERVISOR ====");

    console.log(`Total de maquinas cadastradas: ${maquinas.length}`);

    //Aplicação de Filtro por status
    const emManutencao = maquinas.filter((m) => m.status === "manutencao"); // FILTER: filtra as maquinas nas quais status é igual a manutenção. 
    console.log(`Maquinas em manutencao (${emManutencao.length}):`);
    emManutencao.forEach((m) => console.log(` - ID ${m.id}: ${m.nome}`));  //FOR EACH: percorrer uma lista de maquinas

    // Por setor
    const setorUsinagem = maquinas.filter((m) => m.setor === 'Usinagem'); //FILTER funcionando do mesmo jeito mais comparando setores
    console.log(`Maquinas no setor de Usinagem: ${setorUsinagem.length}`);
}
//Teste
const lista = carregarDados();
gerarRelatorioStatus(lista);