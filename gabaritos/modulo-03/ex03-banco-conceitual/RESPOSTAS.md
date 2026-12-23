# Respostas — Exercício 03 do módulo 03

## Parte 1

| Entidade | Tipo | Atributos |
| --- | --- | --- |
| Cliente | Forte | ● CPF, nome, data de nascimento, endereço (composto: rua, bairro, cidade, estado, CEP), telefones (multivalorado) |
| Conta | Forte | ● número, tipo, data de abertura, saldo |
| Empréstimo | Fraca, depende do Cliente | ◐ data de início, valor, prazo, situação |
| Pagamento | Fraca, depende do Empréstimo | ◐ número da parcela, data, valor |

| Relacionamento | Nomes | Cardinalidades |
| --- | --- | --- |
| Cliente e Conta | é titular de / tem como titular | `(1,n)` junto da Conta e `(1,n)` junto do Cliente |
| Cliente e Empréstimo (identificador) | contrata / é contratado por | `(1,1)` junto do Cliente, `(0,n)` junto do Empréstimo |
| Empréstimo e Pagamento (identificador) | é pago por / paga | `(1,1)` junto do Empréstimo, `(0,n)` junto do Pagamento |

## Parte 2

No diagrama, as barras laterais marcam as entidades fracas, a linha grossa marca o relacionamento que as identifica e o retângulo "Titularidade" é a entidade associativa.

```mermaid
flowchart LR
    CLI[Cliente] ---|"(1,n)"| TIT
    subgraph TIT ["Titularidade"]
        T{"é titular de /<br>tem como titular"}
    end
    TIT ---|"(1,n)"| CON[Conta]
    CLI ---|"(1,1)"| CONTRATA{"contrata /<br>é contratado por"}
    CONTRATA ===|"(0,n)"| EMP[["Empréstimo"]]
    EMP ---|"(1,1)"| PAGA{"é pago por /<br>paga"}
    PAGA ===|"(0,n)"| PAG[["Pagamento"]]
    CLI --- C1(["● CPF"])
    CLI --- C2(["○ nome"])
    CLI --- C3(["○ data de nascimento"])
    CLI --- C4(["○ telefones (multivalorado)"])
    CLI --- END(["○ endereço"])
    END --- E1(["○ rua"])
    END --- E2(["○ bairro"])
    END --- E3(["○ cidade"])
    END --- E4(["○ estado"])
    END --- E5(["○ CEP"])
    CON --- N1(["● número"])
    CON --- N2(["○ tipo"])
    CON --- N3(["○ data de abertura"])
    CON --- N4(["○ saldo"])
    TIT --- TI1(["○ titular ou cotitular"])
    TIT --- TI2(["○ desde"])
    EMP --- M1(["◐ data de início"])
    EMP --- M2(["○ valor"])
    EMP --- M3(["○ prazo em meses"])
    EMP --- M4(["○ situação"])
    PAG --- P1(["◐ número da parcela"])
    PAG --- P2(["○ data"])
    PAG --- P3(["○ valor"])
```

## Parte 3

**a)** O contrato não tem número próprio: "o empréstimo de 4 de maio" não diz de quem. Só o cliente **mais** a data identifica. A conta tem um número que não se repete em toda a financeira, então ela se identifica sozinha, mesmo sendo obrigatório ter um titular.

**b)** CPF do cliente, data de início do empréstimo e número da parcela. A dependência é em cadeia: o pagamento pede emprestado o identificador do empréstimo, que já inclui o do cliente.

**c)** O mesmo cliente pode ser titular de uma conta e cotitular de outra, então não é do cliente. A mesma conta tem um titular e um cotitular, então não é da conta. É do par.

**d)** O Empréstimo passaria a ter identificador próprio e viraria uma entidade forte: sairiam as barras e a linha grossa, e o número entraria como ● identificador. A cardinalidade `(1,1)` junto do Cliente continuaria: o empréstimo ainda precisaria de um cliente.
