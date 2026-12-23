# Respostas — Revisão 1 de modelagem

O diagrama mostra uma solução possível. O consumo é uma entidade associativa entre reserva e item.

```mermaid
flowchart LR
    H["Hóspede"] ---|"(1,1)"| R1{"faz /<br>é feita por"}
    R1 ---|"(0,n)"| R["Reserva"]
    Q["Quarto"] ---|"(1,1)"| R2{"é ocupado em /<br>ocupa"}
    R2 ---|"(0,n)"| R
    C["Categoria"] ---|"(1,1)"| R3{"classifica /<br>pertence a"}
    R3 ---|"(0,n)"| Q
    R ---|"(0,n)"| R4
    subgraph S ["Consumo"]
        R4{"consome /<br>é consumido em"}
    end
    R4 ---|"(0,n)"| I["Item"]
    H --- H1(["● CPF"])
    H --- H2(["○ nome"])
    H --- H3(["○ telefones (multivalorado)"])
    Q --- Q1(["● número"])
    Q --- Q2(["○ andar"])
    C --- C1(["● nome"])
    C --- C2(["○ diária"])
    R --- V1(["● código"])
    R --- V2(["○ entrada"])
    R --- V3(["○ saída"])
    I --- I1(["● nome"])
    I --- I2(["○ preço"])
    R4 --- A1(["○ quantidade"])
    R4 --- A2(["○ preço cobrado"])
```

O identificador `código` da reserva não está no texto: foi criado porque nenhum outro atributo identifica a reserva sozinho.
