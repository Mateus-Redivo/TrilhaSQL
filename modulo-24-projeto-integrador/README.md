# Módulo 24 — Projeto integrador

Agora o banco é seu: do texto de um problema até o banco rodando, com as decisões escritas. Não há exemplo para copiar nem gabarito. Há um roteiro, critérios e o que você aprendeu.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Levantar regras de negócio e transformá-las em um modelo
- [ ] Implementar o banco relacional com restrições, dados e consultas
- [ ] Modelar uma parte do sistema em documentos e justificar
- [ ] Apresentar e defender as suas decisões

## Pré-requisitos

[Módulo 23](../modulo-23-estudo-de-caso/) concluído.

## Conceito

### Temas

Escolha um, ou proponha outro do mesmo porte.

| Tema | O que não pode dar errado |
| --- | --- |
| Clínica veterinária | Dois atendimentos no mesmo horário e veterinário |
| Biblioteca de bairro | O mesmo exemplar emprestado duas vezes |
| Campeonato esportivo | A classificação bater com os jogos |
| Oficina mecânica | O preço de um serviço já feito não mudar |
| Aluguel de equipamentos | Devoluções e multas |

O modelo bancário em [material-apoio](../material-apoio/modelo-bancario/) mostra o nível de detalhe de um modelo maior. Ele serve de consulta, e não de tema.

### Entregas

O fluxo mostra a ordem das cinco entregas.

```mermaid
flowchart LR
    E1["1. Regras<br>de negócio"] --> E2["2. Modelos<br>conceitual e lógico"] --> E3["3. Banco<br>relacional"] --> E4["4. Parte em<br>documentos"] --> E5["5. Apresentação"]
```

| Entrega | Conteúdo | Arquivos |
| --- | --- | --- |
| 1 | Descrição do problema e pelo menos 10 regras numeradas | `regras.md` |
| 2 | Conceitual (Chen) e lógico (pé de galinha), em Mermaid ou draw.io | `modelo.md` |
| 3 | Criação, dados e consultas | `banco.sql`, `consultas.sql` |
| 4 | Uma parte no MongoDB e a justificativa | `banco.js`, `consultas.js`, `decisao.md` |
| 5 | Demonstração de 10 minutos | |

### Requisitos mínimos

**Modelo:** 6 entidades ou mais, um relacionamento N:N, uma entidade fraca ou associativa, nomes dos relacionamentos nos dois sentidos, 3FN (ou a exceção justificada).

**Banco relacional:** chaves primárias e estrangeiras, `NOT NULL`, `UNIQUE` e `CHECK` onde as regras pedem; dados suficientes para as consultas terem graça; 10 consultas com pelo menos duas junções, duas agregações, uma subconsulta e uma view; uma transação; dois índices conferidos com `EXPLAIN`; um usuário com privilégio limitado.

**Documentos:** pelo menos duas coleções, validação em uma delas e um pipeline de agregação.

**Organização:**

```text
meu-projeto/
  README.md
  regras.md
  modelo.md
  relacional/
    banco.sql
    consultas.sql
  documentos/
    banco.js
    consultas.js
  decisao.md
```

Os scripts rodam do zero, em ordem, sem erro.

### Cronograma sugerido

| Semana | Trabalho |
| --- | --- |
| 1 | Tema e regras |
| 2 | Modelos, com revisão de um colega |
| 3 | Banco relacional |
| 4 | Documentos e decisão |
| 5 | Ajustes e apresentação |

**Regra de ouro: cada regra de negócio aparece em algum lugar: no modelo, numa restrição ou escrita como responsabilidade da aplicação.**

## Exemplo guiado

Não há exemplo próprio. Use o [módulo 23](../modulo-23-estudo-de-caso/) como referência de formato e o [como-modelar](../material-apoio/como-modelar.md) como roteiro do modelo.

Experimente: antes de começar, escreva as cinco consultas que o seu sistema mais vai fazer. Elas guiam o modelo.

## Exercícios

Este módulo não tem exercícios: o projeto é o exercício.

## Auto-avaliação

- [ ] Um colega entende o modelo sem eu explicar
- [ ] Cada regra numerada está apontada no modelo ou no script
- [ ] Os scripts rodam num banco vazio
- [ ] Sei dizer o que ficou mais difícil por causa de cada decisão
- [ ] Sei o que mudaria se o sistema crescesse dez vezes

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Começar pelo `CREATE TABLE` | O modelo vira remendo |
| Tema grande demais | Melhor oito tabelas bem feitas que trinta pela metade |
| Script que só roda na sua máquina | Caminhos, dados criados à mão ou ordem errada |
| Documentos copiados das tabelas | A parte em MongoDB precisa de consultas próprias que a justifiquem |

---

Anterior: [Módulo 23](../modulo-23-estudo-de-caso/) | Próximo: fim da trilha
