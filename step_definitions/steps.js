const { Given, When, Then } = require('@cucumber/cucumber');
const assert = require('assert');

// Variáveis para guardar o estado do teste (simulando o banco de dados/tela)
let telaAtual = "";
let usuarioLogado = false;
let nomePlaylistInput = "";
let listaDePlaylists = [];
let mensagemSistema = "";

// ---------------- DADO (GIVEN) ----------------
Given('que estou logado na minha conta do Spotify', function () {
    usuarioLogado = true;
    console.log("TESTE: Usuário logado? " + usuarioLogado);
});

Given('que estou na tela {string}', function (nomeTela) {
    telaAtual = nomeTela;
    console.log("TESTE: Navegou para a tela: " + telaAtual);
});

// ---------------- QUANDO (WHEN) ----------------
When('clico no botão {string}', function (botao) {
    console.log(`TESTE: Clicou no botão [${botao}]`);
});

When('defino o nome da playlist como {string}', function (nome) {
    if (nome === "(Vazio)") {
        nomePlaylistInput = ""; // Simula usuário não digitando nada
    } else {
        nomePlaylistInput = nome;
    }
    console.log(`TESTE: Digitou o nome: "${nomePlaylistInput}"`);
});

When('clico em {string}', function (botao) {
    console.log(`TESTE: Clicou em [${botao}]`);
    
    // Lógica simulada do sistema
    if (botao === "Salvar") {
        if (nomePlaylistInput === "") {
            listaDePlaylists.push("Minha Playlist nº 1");
            mensagemSistema = "Criada com nome padrão";
        } else {
            listaDePlaylists.push(nomePlaylistInput);
            mensagemSistema = "Playlist criada com sucesso";
        }
    }
});

// ---------------- ENTÃO (THEN) ----------------
Then('a playlist {string} deve ser exibida na minha lista', function (nomeEsperado) {
    // Verifica se o nome está na lista simulada
    const existe = listaDePlaylists.includes(nomeEsperado);
    console.log(`TESTE: Verificando se "${nomeEsperado}" está na lista...`);
    
    // O assert falha o teste se a condição for falsa
    assert.strictEqual(existe, true, `Erro: A playlist ${nomeEsperado} não foi encontrada.`);
});

Then('uma mensagem de confirmação {string} deve aparecer', function (msgEsperada) {
    // Simulando que a mensagem do sistema contém o texto esperado
    console.log(`TESTE: Mensagem exibida: "${mensagemSistema}"`);
    assert.match(mensagemSistema, /Playlist criada/);
});

Then('o sistema deve exibir o resultado {string}', function (resultadoEsperado) {
    console.log(`TESTE: Resultado obtido: "${mensagemSistema}" | Esperado: "${resultadoEsperado}"`);
    assert.strictEqual(mensagemSistema, resultadoEsperado);
});