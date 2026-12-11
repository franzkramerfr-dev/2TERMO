const { carregarDados } = require("./aula1");

function gerarRelatorioStatus(maquinas) {
    console.log("=== RELATORIO DO SUPERVISOR ===");

    console.log(`total de maquinas cadastradas: ${maquinas.length}`);

    //Aplicação de filtro por status
    const emManutencao= maquinas.filter((m) => m.status === "manutencao"); // dentro do parâmetro inserimos uma váriavel 'm' e implicamos dizendo que o m.status precisa obrigatoriamente ser igual ao status que eu desejo buscar.
    console.log(`Maquinas em manutencao (${emManutencao.length}):`);
    emManutencao.forEach((m) => console.log(` - ID ${m.id}: ${m.nome}`)); // O forEach() serve para varrer todos os objetos da lista e retornar aquilo que eu desejo buscar.

    //Por setor
    const setorUsinagem = maquinas.filter((m) => m.setor === 'Usinagem');
    console.log(`Maquinas no setor de Usinagem: ${setorUsinagem.length}`);

} 

//teste
const lista = carregarDados();
gerarRelatorioStatus(lista);