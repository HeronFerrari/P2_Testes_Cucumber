# language: pt
Funcionalidade: Criar e Gerenciar Playlists no Spotify
  Como um usuário amante de música
  Quero criar playlists personalizadas
  Para que eu possa organizar minhas músicas favoritas por humor ou gênero

  Contexto:
    Dado que estou logado na minha conta do Spotify
    E que estou na tela "Sua Biblioteca"

  Cenario: Criar uma nova playlist específica (Caminho Feliz)
    Quando clico no botão "Criar Playlist"
    E defino o nome da playlist como "Treino Pesado"
    E clico em "Salvar"
    Então a playlist "Treino Pesado" deve ser exibida na minha lista
    E uma mensagem de confirmação "Playlist criada com sucesso" deve aparecer

  @outline
  Esquema do Cenario: Validar regras de criação de Playlist (Variações)
    Quando clico no botão "Criar Playlist"
    E defino o nome da playlist como "<Nome>"
    E clico em "Salvar"
    Então o sistema deve exibir o resultado "<Resultado>"

    Exemplos:
      | Nome                  | Resultado                       |
      | Rock 2024             | Playlist criada com sucesso     |
      | A                     | Playlist criada com sucesso     |
      | @#$%&* | Playlist criada com sucesso     |
      | (Vazio)               | Criada com nome padrão          |