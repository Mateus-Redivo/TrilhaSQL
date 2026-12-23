# Respostas — Exercício 02 do módulo 03

Este é o modelo usado nos módulos seguintes.

## Parte 1

### Entidades e atributos

| Entidade | Atributos |
| --- | --- |
| Turma | ● nome + ● ano letivo (identificador composto pelos dois), turno |
| Aluno | ● matrícula, nome, e-mail, data de nascimento, telefones (multivalorado), idade (derivado) |
| Disciplina | ● código, nome, carga horária |
| Professor | ● código funcional, nome, e-mail |
| Nota (associativa entre Aluno e Disciplina) | ◐ bimestre, valor |

A turma não pode ser identificada só pelo nome, porque existe um 2A a cada ano. A dupla nome e ano letivo não se repete.

A nota é uma **entidade associativa**. Ela nasce do relacionamento N:N entre Aluno e Disciplina, mas o par sozinho não a identifica: o mesmo aluno tem quatro notas na mesma disciplina. Cada nota é identificada pelo par **mais o bimestre**, que é o identificador parcial (◐).

A média de cada disciplina é derivada das notas e não é guardada em lugar nenhum: é calculada na hora do boletim, como a idade.

### Relacionamentos

| Relacionamento | Frase 1 | Frase 2 | Cardinalidades |
| --- | --- | --- | --- |
| Turma **tem** / **está em** Aluno | Uma turma tem de 1 a 40 alunos | Um aluno está em exatamente 1 turma | `(1,1)` junto da Turma, `(1,40)` junto do Aluno |
| Professor **dá** / **é dada por** Disciplina | Um professor dá de 0 a n disciplinas | Uma disciplina é dada por exatamente 1 professor | `(1,1)` junto do Professor, `(0,n)` junto da Disciplina |
| Aluno **é avaliado em** / **avalia** Disciplina | Um aluno é avaliado em 0 a n disciplinas | Uma disciplina avalia de 0 a n alunos | `(0,n)` dos dois lados |

### O que ficou de fora

- "Escola": o sistema é de uma escola só.
- "Sistema" e "boletim": o boletim é uma consulta que junta aluno, notas e médias, e não algo a guardar.
- "Coordenação": só explica por que um professor pode não dar disciplina; a escola não pediu para guardar quem é da coordenação.

## Parte 2

O diagrama completo em Chen. O retângulo "Nota" em volta do losango é a entidade associativa, e os atributos saem dele.

```mermaid
flowchart LR
    TUR[Turma] ---|"(1,1)"| TEM{"tem /<br>está em"}
    TEM ---|"(1,40)"| ALU[Aluno]
    PRO[Professor] ---|"(1,1)"| DA{"dá /<br>é dada por"}
    DA ---|"(0,n)"| DIS[Disciplina]
    ALU ---|"(0,n)"| NOTA
    subgraph NOTA ["Nota"]
        AV{"é avaliado em /<br>avalia"}
    end
    NOTA ---|"(0,n)"| DIS
    NOTA --- BIM(["◐ bimestre"])
    NOTA --- VAL(["○ valor"])
    TUR --- T1(["● nome"])
    TUR --- T2(["● ano letivo"])
    TUR --- T3(["○ turno"])
    ALU --- A1(["● matrícula"])
    ALU --- A2(["○ nome"])
    ALU --- A3(["○ e-mail"])
    ALU --- A4(["○ data de nascimento"])
    ALU --- A5(["○ telefones (multivalorado)"])
    ALU --- A6(["○ idade (derivado)"])
    DIS --- D1(["● código"])
    DIS --- D2(["○ nome"])
    DIS --- D3(["○ carga horária"])
    PRO --- P1(["● código funcional"])
    PRO --- P2(["○ nome"])
    PRO --- P3(["○ e-mail"])
```

## Para pensar

Do jeito que está, o modelo guarda só a turma atual: quando o aluno passa para o 3A, a ligação com o 2A de 2025 se perde. Para guardar o histórico, o relacionamento Turma e Aluno teria de virar N:N (um aluno passa por várias turmas ao longo dos anos), com o ano letivo servindo para diferenciar as passagens.
