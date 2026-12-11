const fs = require('node:fs');
const path = require('node:path');

const { carregarDados } = require("./aula01"); 
const { salvarMaquinas } = require("./aula04"); 

function adicionarMaquinaComValidacao(novaMaquina) {
    const maquinas = carregarDados(); // Cria uma variável máquinas para armazenar a função criada na aula 1.

    const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id);

    if (idJaExiste) {
        console.error(`[Erro] Operacao cancelada. ja existe maquina com ID`);
        return false;
    }
    maquinas.push(novaMaquina); // O push serve para empurrar a informação novaMaquina para dentro de maquinas.
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ${novaMaquina.nome} adicionada com sucesso!`);
    return true;

}
// Teste de gravação
adicionarMaquinaComValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"}); // Deve falhar
adicionarMaquinaComValidacao({id: 5, nome: "Guilhotina Hidraulica", setor: "Corte", status: "operacional"}); // Deve funcionar