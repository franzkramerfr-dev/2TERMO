const fs = require('node:fs');
const path = require('node:path');

const lista = path.join(__dirname, 'maquinas.json');

// Trecho base para carregamento do array json ↓ 
function carregarDados() {
    if (!fs.existsSync(lista)) return [];
    const texto = fs.readFileSync(lista, 'utf-8');
    if(!texto.trim()) return [];
    return JSON.parse(texto);
}
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}

// Ativar a trava de segurança do ID
function AtualizarMaquina(id, dadosAtualizados) {
    const maquinas = carregarDados();
    const indice = maquinas.findIndex((m) => m.id === id);

    if (indice === -1) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada.`)
        return false;
    } //  O indice === -1 valida se o arquivo JSON realmente é uma array pois uma array começa na posição 0.
    // Trava:
    if ('id' in dadosAtualizados && dadosAtualizados.id !== id) {
        console.warn("[SEGURANCA] Tentativa de alterar o ID bloqueada. O ID original foi mantido.");
        delete dadosAtualizados.id;
    } // Esse if serve para atualizar os campos que estão presentes no arquivo JSON, portanto, o arquivo não permite apagar o ID: 888 pois ele não existe dentro do JSON. OBS: o && valida se os dois campos são iguais com o ID que eu desejo alterar.

    maquinas[indice] = {
        ...maquinas[indice], // Analisa o array inteiro.
        ...dadosAtualizados // Verifica os dados que eu atualizei.
    }; // Mesclar dados atualizados com antigos

    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ID ${id} atualizada com sucesso`),maquinas[indice];
    return true;
}
console.log("Teste de atualizacao seguro")
AtualizarMaquina(3, {
    nome: "Prensa 200T chinellato",
    id: 888
})

