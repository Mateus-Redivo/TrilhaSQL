# Respostas — Exercício 01 do módulo 06

| Campo | Tipo | Por quê |
| --- | --- | --- |
| Matrícula | `INT AUTO_INCREMENT` | Número que o banco gera, um por aluno |
| Nome | `VARCHAR(100)` | Texto de tamanho variável |
| CPF | `CHAR(11)` | Sempre 11 algarismos, e o zero da frente importa |
| Data de nascimento | `DATE` | Dia, sem hora |
| CEP | `CHAR(8)` | Sempre 8 algarismos, com zero à esquerda possível |
| Telefone | `VARCHAR(20)` | Tem parênteses, traço e tamanhos diferentes |
| Altura | `DECIMAL(3, 2)` | 1.75: um dígito antes e dois depois |
| Peso | `DECIMAL(5, 2)` | Até 999.99 |
| Mensalidade | `DECIMAL(8, 2)` | Dinheiro é exato |
| Data e hora da matrícula | `DATETIME` | Momento, com hora |
| Atestado entregue | `BOOLEAN` | Sim ou não |
| Estado | `CHAR(2)` | Sempre duas letras |
| Observações | `TEXT` | Texto livre e longo |

Outros tamanhos podem estar certos, desde que caibam os valores reais.

## O que daria errado com as sugestões

- `telefone INT`: `44998112233` passa do maior `INT` (2147483647) e é recusado com o erro 1264; `(44) 99811-2233` nem é número.
- `mensalidade FLOAT`: somar muitas mensalidades acumula diferenças de centavos, e uma comparação com `=` pode não encontrar o valor gravado.
- `data_nascimento VARCHAR(10)`: aceita `'31/02/2000'` e `'ontem'`, ordena `'10/01/2001'` antes de `'25/12/1990'` e não permite calcular a idade sem recortar texto.
