programa
{
    funcao inicio()
    {
    cadeia titulo[10], genero[10],termo_pesquisa = "", filme_mais_longo = ""
    inteiro duracao[10], opcao = 0, total = 0, i = 0, soma_duracao = 0,  maior_duracao = 0 
    logico encontrado = falso
    real media_duracao = 0.0

    enquanto(opcao != 5)
    {
     escreva("\n====== SISTEMA DE CADASTRO DE FILMES ======\n")
     escreva("1 - Cadastrar Filme\n")
     escreva("2 - Listar todos os Filmes\n")
     escreva("3 - Pesquisar Filme pelo título\n")
     escreva("4 - Mostrar Estatísticas\n")
     escreva("5 - Encerrar o programa\n")
     escreva("Opção: ")
     leia(opcao)

     escolha(opcao)
     {
        caso 1: {
          se(total < 10) {
    escreva("\n--- NOVO CADASTRO DE FILME ---\n")
    escreva("Título do filme: ")
    leia(titulo[total])
    escreva("Gênero do filme: ")
    leia(genero[total])
    escreva("Duração (em minutos): ")
    leia(duracao[total])
    total++
    escreva("\nFilme cadastrado com sucesso!\n")
          }senao{
    escreva("\nErro: Limite de 10 filmes atingido!\n")
    }pare
 }
    caso 2:{
    se(total > 0) {
    escreva("==========LISTA DE FILMES============")
    para(i = 0; i < total; i++)
 {
    escreva("Filme #", i + 1, "\n")
    escreva("  Título:  ", titulo[i], "\n")
    escreva("  Gênero:  ", genero[i], "\n")
    escreva("  Duração: ", duracao[i], " minutos\n")
 }
} senao {
       escreva("\nNenhum filme cadastrado para listar!\n")
  }
 pare }
    caso 3: {
   se(total > 0){
    encontrado = falso
    escreva("\nDigite o título do filme que deseja buscar: ")
    leia(termo_pesquisa)
    escreva("\n--- RESULTADO DA BUSCA ---\n")
    para(i = 0; i < total; i++)
     {
    se(titulo[i] == termo_pesquisa)
 {
    escreva("Filme encontrado na posição ", i + 1, ":\n")
    escreva("  Título:  ", titulo[i], "\n")
    escreva("  Gênero:  ", genero[i], "\n")
    escreva("  Duração: ", duracao[i], " minutos\n")
   encontrado = verdadeiro
   }
  } se(nao encontrado){
   escreva("Filme '", termo_pesquisa, "' não foi encontrado.\n") }
   } senao {
    escreva("\nNenhum filme cadastrado para pesquisar!\n")
  } pare
 }

   caso 4:
 {se(total > 0) {
  soma_duracao = 0
   maior_duracao = duracao[0]
   filme_mais_longo = titulo[0]
    para(i = 0; i < total; i++)
  {
     soma_duracao = soma_duracao + duracao[i]

   se(duracao[i] > maior_duracao)
  {
   maior_duracao = duracao[i]
    filme_mais_longo = titulo[i]
  }}

 media_duracao = (soma_duracao * 1.0) / total

escreva("\n====== ESTATÍSTICAS DO CADASTRO ======\n")
  escreva("1. Total de filmes cadastrados: ", total, " de 10.\n")
  escreva("2. Média de duração dos filmes: ", media_duracao, " minutos.\n")
  escreva("3. Filme mais longo: '", filme_mais_longo, "' com ", maior_duracao, " minutos.\n")
 } senao {
  escreva("\nSem dados suficientes para gerar estatísticas!\n")
 } pare }

   caso 5:{
   escreva("\nPrograma Encerado!\n")
   pare
  }
   caso contrario:{
escreva("\nOpção inválida! Tente novamente.\n")
 } }}}
}