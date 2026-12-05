# Sistema de Gerenciamento de Pet Shop

Trabalho prático da disciplina de **Lógica de Programação** (EEEP Maria Cavalcante Costa), desenvolvido em **Portugol** para execução em console.

## Tema
**09 — Sistema de Pet Shop:** organização de cadastro de pets, agendamento de serviços, controle de agenda, alteração/cancelamento, conclusão de atendimentos e relatório financeiro.

## Integrantes da Equipe
* Marcos
* Beatriz
* Jheniffer
* Dávila
* Sophia

## Objetivo
Gerenciar o atendimento de um pequeno pet shop via console, armazenando dados em vetores, impedindo conflitos no mesmo espaço (1 ou 2) em igual data e horário, e contabilizando receitas apenas para serviços concluídos.

## Funcionalidades do Sistema
* **1 - Cadastrar pet:** cadastra nome do pet, tutor e espécie (até 10 pets), bloqueando nomes duplicados.
* **2 - Agendar servico:** vincula um pet já cadastrado a um serviço (*Banho* - R$ 40, *Tosa* - R$ 50, *Banho e tosa* - R$ 80, *castração* - R$ 230 ou *vacinação* - R$ 63), data, horário e espaço (`1` ou `2`), verificando se o espaço já está ocupado naquele dia e hora.
* **3 - Consultar agenda:** exibe os atendimentos não cancelados com número, pet, serviço, data, horário, espaço e situação.
* **4 - Alterar atendimento:** permite alterar data, horário e espaço (`1` ou `2`) de um atendimento com situação `"Agendado"`, validando conflitos com outros atendimentos ativos.
* **5 - Cancelar atendimento:** altera a situação de um atendimento `"Agendado"` para `"Cancelado"`.
* **6 - Concluir servico:** altera a situação de um atendimento `"Agendado"` para `"Concluido"`.
* **7 - Relatorio financeiro:** soma e exibe a quantidade de serviços concluídos e a receita total (`R$`) apenas dos atendimentos com situação `"Concluido"`.
* **0 - Sair:** encerra a execução do programa.

## Como Executar
1. Acesse o [portugol.dev](https://portugol.dev) (ou abra o Portugol Studio).
2. Abra ou cole o conteúdo do arquivo `Trabalho de lógica_ Petshop.por`.
3. Clique em **Executar** e use os números do menu no console.

## Divisão das Contribuições
* **Marcos:** Levantamento de requisitos, desenho do menu principal e fluxo de navegação.
* **Beatriz:** Vetores de pets e atendimentos, cadastro e consulta da agenda.
* **Jheniffer:** Validações de entradas, bloqueio de horário/espaço ocupado e regras de alteração/cancelamento.
* **Dávila:** Funções (`buscarPet`, `horarioOcupado`, conclusão e relatório financeiro) e cálculo da receita.
* **Sophia:** Testes do sistema, revisão do código e documentação/organização no GitHub.

## Casos de Teste

| Caso | Ação Realizada | Entrada / Cenário | Resultado Esperado |
| :--- | :--- | :--- | :--- |
| **CT01** | Cadastrar pet válido | Opção `1`, informar nome inédito, tutor e espécie | Exibe `"Pet cadastrado com sucesso!"` e incrementa o total de pets. |
| **CT02** | Cadastrar pet já existente *(Entrada inválida)* | Opção `1` informando um nome de pet já cadastrado | Exibe `"Pet ja cadastrado!"` e não duplica o registro. |
| **CT03** | Agendar em espaço/horário ocupado *(Entrada inválida)* | Opção `2` na mesma data, horário e espaço (`1` ou `2`) de um atendimento ativo | Exibe `"Horario ja ocupado nesse espaco!"` e não registra o conflito. |
| **CT04** | Concluir serviço e gerar relatório financeiro | Opção `6` em um atendimento agendado e depois opção `7` | Marca como `"Concluido"` e soma o valor correspondente na receita total. |
| **CT05** | Informar opção inválida no menu *(Entrada inválida)* | Digitar `9` ou `-1` no menu principal | Exibe `"Opcao invalida!"` e retorna ao menu sem encerrar. |
| **CT06** | Cancelar atendimento agendado | Opção `5` escolhendo um atendimento `"Agendado"` | Muda a situação para `"Cancelado"` e ele deixa de aparecer como ativo na agenda. |
