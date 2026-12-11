const busca = require('./aula1') // Permite que eu utilize a função exportada no arquivo citado.

function buscarPorId(maquinas, id) {
    const encontrada = maquinas.find((m) => m.id === id); // O find serve para procurar; dentro do parâmetro inserimos uma váriavel 'm' e implicamos dizendo que o m.id precisa obrigatoriamente ser igual ao id que procuro.
    return encontrada ?? null; // A função do ?? serve para comparar 'encontrada' com 'null' e retornar uma delas, bem semelhante a ||. 
} 

const lista = busca.carregarDados();

const busca1 = buscarPorId(lista, 2);
console.log("Busca ID 2:", busca1 ? busca1.nome : "Maquina encontrada."); // Cria uma váriavel const para armazenar a função e exibi-lá depois no console.log

const busca2 = buscarPorId(lista, 99);
console.log("Busca ID 99:", busca2 ? busca2.nome : "Maquina nao encontrada."); // Cria uma váriavel const para armazenar a função e exibi-lá depois no console.log, porém irá dar erro pois não existe nenhuma máquina com ID: 99 no JSON.