const fs = require('node:fs'); // Importa a biblioteca 'fs' nativa do node utilizando o require.
const path = require("node:path"); // Importa a biblioteca 'path' nativa do node utilizando o require.

const caminho_arquivo = path.join(__dirname, 'maquinas.json'); // Utiliza o path.join para dizer ao computador que o arquivo está no mesmo diretório e se chama 'maquinas.json'.

function carregarDados(){
    try{
        if(!fs.existsSync(caminho_arquivo)){
            console.warn("aviso: 'maquinas.json' nao encontrado. Iniciando lista vazia.");
            return[];
        } // O try/catch é essencial para mesmo que o programa apresente erro, ele continue rodando e não aconteça uma pane no sistema. O if irá servir para verificar se o arquivo existe; se caso ele não existir, irá apresentar o console.warn e retornar ao usuário uma array vazia.

        const texto = fs.readFileSync(caminho_arquivo, 'utf-8'); // cria uma váriavel 'texto' para ler o arquivo que determinamos anteriormente em 'caminho_arquivo, sicroniza o arquivo na máquina e o utf-8 serve para ler o arquivo como texto e codificar na norma que o computador entende.

        if (!texto.trim()) {
            return [];
        } // Se tiver um espaço vazio dentro do array, o trim() descarta esse espaço e retornar uma linha formatada corretamente.

        return JSON.parse(texto); // dentro do JSON.parse() eu coloquei a váriavel que eu determinei para ler o arquivo afim de retornar o texto presente em JavaScript.
    }catch (erro) {
        console.error("Erro critico ao carregar dados:", erro.message);
        return [];
    } // Se todo o try der errado, o catch executa apresentando uma mensagem de erro.

}

const dados = carregarDados(); // Agora toda minha função se chama dados.
console.log("Maquinas carregadas com sucesso:", dados.length); // Apresenta uma mensagem de quantas máquinas foram carregadas usando o dados.length para mostrar o número de máquinas.

module.exports = {
    carregarDados
} // Permite exportar a função para ser utilizada em outro arquivo.