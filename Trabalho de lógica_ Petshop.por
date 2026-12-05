programa
{
    cadeia nomePet[10],tutor[10],  especie[10]
    cadeia servico[10], data[10], horario[10], situacao[10]
    inteiro petAtendimento[10], espaco[10]
    real valor[10]
    inteiro totalPets = 0 
    inteiro totalAtendimentos = 0

    funcao inicio()
    {
  inteiro opcao
enquanto (verdadeiro) 
  {
    escreva("\n","== SISTEMA PET SHOP ==","\n")
    escreva("1 - Cadastrar pet","\n")
    escreva("2 - Agendar servico","\n")
    escreva("3 - Consultar agenda","\n")
    escreva("4 - Alterar atendimento","\n")     escreva("5 - Cancelar atendimento","\n")
    escreva("6 - Concluir servico","\n")
    escreva("7 - Relatorio financeiro","\n")
    escreva("0 - Sair","\n")
    escreva("Escolha uma opcao: ") 
     leia(opcao)
   se (opcao == 1)  {
     cadastrarPet() 
  }
  senao se (opcao == 2)  {
     agendarServico()
  }
  senao se (opcao == 3) {
     consultarAgenda()
  }
  senao se (opcao == 4) {
     alterarAtendimento()
  }
   senao se (opcao == 5) {
     cancelarAtendimento()
  }
   senao se (opcao == 6) {
     concluirServico()
  }
   senao se (opcao == 7){
     relatorioFinanceiro()
  }
    senao se (opcao == 0){
     escreva("Sistema encerrado!")
  pare
 }
    senao {
      escreva("Opcao invalida!\n")
 }
        }
    }


    funcao inteiro buscarPet(cadeia nome)  {
        para (inteiro i = 0; i < totalPets; i++)
        {
   se (nomePet[i] == nome) {
    retorne i
 }
    }
    retorne -1
    }
    funcao cadastrarPet() {
      cadeia nome
   se (totalPets >= 10)
        {
    escreva("Limite de pets atingido!\n")
   retorne
        }
   escreva("Nome do pet: ")
 leia(nome)
  se (buscarPet(nome) != -1) {
   escreva("Pet ja cadastrado!\n")
   retorne
        }

  nomePet[totalPets] = nome
   escreva("Nome do tutor: ")
 leia(tutor[totalPets])
   escreva("Especie do pet: ")
 leia(especie[totalPets])
   totalPets = totalPets + 1
  escreva("Pet cadastrado com sucesso!\n")
    }

    funcao logico horarioOcupado(cadeia dia, cadeia hora, inteiro sala) {
        para (inteiro i = 0; i < totalAtendimentos; i++)
        {
   se (data[i] == dia e horario[i] == hora e espaco[i] == sala e situacao[i] != "Cancelado"){
    retorne verdadeiro
 }
   }
  retorne falso
    }

  funcao agendarServico() {
    cadeia nome, dia, hora
    inteiro pet, sala, tipo
    real preco
  se (totalAtendimentos >= 10) {
   escreva("Limite de atendimentos atingido!\n")
     retorne
  }
  escreva("Nome do pet: ")
    leia(nome)
    pet = buscarPet(nome)
  se (pet == -1) {
   escreva("Pet nao encontrado!\n")
     retorne
        }
  escreva("Servicos:\n")
  escreva("1 - Banho (40 reais)\n")
  escreva("2 - Tosa (50 reais)\n")
  escreva("3 - Banho e tosa (80 reais)\n")
  escreva("4 - castração (230 reais)","\n")
  escreva("5 _ vacinação (63 reais)","\n")
  escreva("Escolha: ")
    leia(tipo)

  se (tipo == 1){
    servico[totalAtendimentos] = "Banho"
    preco = 40.0
        }
  senao se (tipo == 2){
    servico[totalAtendimentos] = "Tosa"
    preco = 50.0
        }
  senao se (tipo == 3){
    servico[totalAtendimentos] = "Banho e tosa"
    preco = 80.0
        }
        senao se (tipo ==4 ){
          servico[totalAtendimentos] = "castração"
       preco = 230.0
        }
        senao se(tipo == 5){
          servico[totalAtendimentos] ="vacinação"
        preco =63.0
        }
  senao{
  escreva("Servico invalido!\n")
    retorne
  }
  escreva("Data: ")
    leia(dia)
  escreva("Horario: ")
    leia(hora)
  escreva("Espaco de atendimento (1 ou 2): ")
    leia(sala)
  se (sala < 1 ou sala > 2){
  escreva("Espaco invalido!\n")
    retorne
    }
  se (horarioOcupado(dia, hora, sala)) {
   escreva("Horario ja ocupado nesse espaco!\n")
     retorne
        }

  petAtendimento[totalAtendimentos] = pet
  data[totalAtendimentos] = dia
  horario[totalAtendimentos] = hora
  espaco[totalAtendimentos] = sala
  valor[totalAtendimentos] = preco
  situacao[totalAtendimentos] = "Agendado"
  totalAtendimentos = totalAtendimentos + 1
   escreva("Atendimento agendado com sucesso!\n")
    }

  funcao consultarAgenda()
    {
   se (totalAtendimentos == 0) {
   escreva("Nenhum atendimento cadastrado.\n")
     retorne
  }
  para (inteiro i = 0; i < totalAtendimentos; i++) {
    se (situacao[i] != "Cancelado")
 {
   escreva("\nAtendimento: ", i + 1, "\n")
   escreva("Pet: ", nomePet[petAtendimento[i]], "\n")
   escreva("Servico: ", servico[i], "\n")
   escreva("Data: ", data[i], "\n")
   escreva("Horario: ", horario[i], "\n")
   escreva("Espaco: ", espaco[i], "\n")
   escreva("Situacao: ", situacao[i], "\n")
      }
    }
  }

  funcao alterarAtendimento(){
    inteiro numero, sala
    cadeia dia, hora
  consultarAgenda()
    escreva("Numero do atendimento: ")
     leia(numero)
  numero = numero - 1
  se (numero < 0 ou numero >= totalAtendimentos){
    escreva("Atendimento invalido!\n")
      retorne
 }
  se (situacao[numero] != "Agendado"){
    escreva("Somente atendimentos agendados podem ser alterados.\n")
      retorne
        }
    escreva("Nova data: ")
     leia(dia)
    escreva("Novo horario: ")
     leia(hora)
    escreva("Novo espaco (1 ou 2): ")
      leia(sala)
  se (sala < 1 ou sala > 2)
 {
    escreva("Espaco invalido!\n")
     retorne
 }
  para (inteiro i = 0; i < totalAtendimentos; i++)
 {
  se (i != numero e data[i] == dia e horario[i] == hora e espaco[i] == sala e situacao[i] != "Cancelado") {
    escreva("Horario ja ocupado!\n")
     retorne
  }
 }
  data[numero] = dia
  horario[numero] = hora
  espaco[numero] = sala
    escreva("Atendimento alterado!\n")
    }

   funcao cancelarAtendimento()
    {
    inteiro numero
  consultarAgenda()
   escreva("Numero do atendimento para cancelar: ")
   leia(numero)
   numero = numero - 1
  se (numero < 0 ou numero >= totalAtendimentos)
   {
    escreva("Atendimento invalido!\n")
     retorne 
      }
  se (situacao[numero] == "Agendado")
 {
    situacao[numero] = "Cancelado"
    escreva("Atendimento cancelado!\n")
 }
  senao
 {
     escreva("Esse atendimento nao pode ser cancelado.\n")
 }
   }

  funcao concluirServico()
  {
   inteiro numero
   consultarAgenda()
   escreva("Numero do atendimento concluido: ")
    leia(numero)
   numero = numero - 1
   se (numero < 0 ou numero >= totalAtendimentos) {
   escreva("Atendimento invalido!\n")
     retorne
 }
   se (situacao[numero] == "Agendado")
 {
   situacao[numero] = "Concluido"
    escreva("Servico concluido!\n")
 }
   senao {
    escreva("Atendimento nao esta agendado.\n")
}
    }
    
  funcao relatorioFinanceiro() {
  real receita = 0.0
  inteiro concluidos = 0
   para (inteiro i = 0; i < totalAtendimentos; i++)
   {
   se (situacao[i] == "Concluido")
  {
    receita = receita + valor[i]
     concluidos = concluidos + 1
 }
   }
   escreva("\n===== RELATORIO FINANCEIRO =====\n")
   escreva("Servicos concluidos: ", concluidos, "\n")
   escreva("Receita total: R$ ", receita, "\n") 
    }
}
