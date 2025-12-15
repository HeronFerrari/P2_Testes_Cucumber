# language: pt
Funcionalidade: Criar e Gerenciar Playlists no Spotify
  Como um usuário amante de música
  Quero criar playlists personalizadas
  Para que eu possa organizar minhas músicas favoritas por humor ou gênero

  Contexto:
    Dado que estou logado na minha conta do Spotify
    E que estou na tela "Sua Biblioteca"

  Cenario: Criar uma nova playlist com sucesso
    Quando clico no botão "Criar Playlist"
    E defino o nome da playlist como "Treino Pesado"
    E clico em "Salvar"
    Então a playlist "Treino Pesado" deve ser exibida na minha lista de bibliotecas
    E uma mensagem de confirmação "Playlist criada" deve aparecer

  Esquema do Cenario: Tentar criar playlist sem nome (Nome padrão)
    Quando clico no botão "Criar Playlist"
    E não digito nenhum nome
    E clico em "Salvar"
    Então a playlist deve ser criada automaticamente com o nome "Minha Playlist nº 1"

  @outline
  Esquema do Cenario: Validar limites de caracteres no nome da Playlist
    Quando clico no botão "Criar Playlist"
    E preencho o nome da playlist com "<Nome>"
    E clico em "Salvar"
    Então o sistema deve exibir a mensagem ou comportamento "<Resultado>"

    Exemplos:
      | Nome                  | Resultado                                |
      | Rock 2024             | Playlist criada com sucesso              |
      | A                     | Playlist criada com sucesso              |
      | @#$%&* | Playlist criada com sucesso              |
      | (Vazio)               | Playlist criada com nome padrão          |