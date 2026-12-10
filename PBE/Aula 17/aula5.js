const { carregarDados } = require("./aula1");

function adicionarMaquinasComValidacao(novaMaquina){
    const maquinas = carregarDados;

    const idJaExiste = maquinas.some((m)=> m.id === novaMaquina.id);

    if (idJaExiste) {
        console.error(`[Erro] Operacao cancelada: Já existe uma maquina com o ID ${novaMaquina.id}.`)
    }

    maquinas.push(novaMaquina);
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina '${novaMaquina.nome}' adicionada com sucesso!`);
    return true;
}

//Teste de gravação
adicionarMaquinasComValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"})
adicionarMaquinasComValidacao({id: 5, nome: "Guilhotina Hidraulica", setor: "Usinagem", status: "operacional"}); //Deve salvar