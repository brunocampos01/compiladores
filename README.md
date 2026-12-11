# Compiladores
![License](https://img.shields.io/badge/Code%20License-MIT-blue.svg)
![java](https://img.shields.io/badge/UFSC-Compiladores-blue.svg)

## Trabalho
Desenvolvimento de um compilador para a linguagem X+++ (extensão da linguagem X++ do livro
_Como Construir um Compilador_, Delamaro, 2004):
- [Analisador Léxico](trabalho_parte_01-analisador_lexico/)
- [Analisador Sintático](trabalho_parte_02-analisador_sintatico/)
- [Árvore Sintática](trabalho_parte_03-arvore_sintatica/)

A pasta [livro_como_construir_compilador](livro_como_construir_compilador/) contém o código de
referência do livro, capítulo a capítulo.

## Requisitos
| Requisite                               | Version          |
|-----------------------------------------|------------------|
| Java (JDK, com `java` e `javac`)        | 8 ou superior    |
| Java Compiler Compiler (JavaCC)         | 7.0.10           |

O JavaCC só é necessário para regerar o parser a partir do arquivo `.jj`. O código gerado
(`parser/*.java`) já está no repositório.

## Utilização
Todos os comandos abaixo são executados **dentro da pasta de cada parte**
(ex.: `cd trabalho_parte_03-arvore_sintatica`).

### Gerar Parser
```bash
javacc -GRAMMAR_ENCODING=UTF-8 "parser/langX+++.jj"
# no Windows, para gerar os arquivos em UTF-8:
# java -Dfile.encoding=UTF-8 -cp javacc.jar javacc -GRAMMAR_ENCODING=UTF-8 "parser/langX+++.jj"
```

### Compilar
```bash
javac -encoding UTF-8 parser/langX.java
```

### Analisador Léxico (parte 01)
```bash
java parser.langX -short testes_e_logs/teste_lexico.x
java parser.langX -short testes_e_logs/teste_lexico_com_erro.x
```

### Debug - Analisador Sintático (partes 02 e 03)
```bash
java parser.langX -debug_AS testes_e_logs/debugAS.x
java parser.langX -debug_recovery testes_e_logs/teste_com_erro_classbody.x
```

### Árvore Sintática (parte 03)
```bash
java parser.langX -print_tree testes_e_logs/teste_expressoes_logicas.x
java parser.langX -print_tree testes_e_logs/bintree.x
```

A árvore só é impressa quando não há erros léxicos nem sintáticos.

### Testes automatizados
Na raiz do repositório:
```bash
./run_tests.sh            # compila as 3 partes e compara cada testes_e_logs/*.x com testes_e_logs/expected/*.txt
./run_tests.sh --update   # regrava as saídas esperadas (revise o git diff antes de fazer commit)
```

### Literais da linguagem X+++
| Tipo    | Exemplos                                              |
|---------|-------------------------------------------------------|
| int     | `10`, `17o` (octal), `0FFh` (hexadecimal), `101b` (binário) |
| long    | `10L`                                                 |
| short   | `3S`                                                  |
| byte    | `7Y`                                                  |
| float   | `1.5`, `1.`, `2.5F`, `10F`                            |
| string  | `"texto"`                                             |

#### Notas
- Os arquivos `langX+++.jj` foram indentados com 4 espaços.
- Encoding dos arquivos: UTF-8.

---

<p  align="left">
    <br/>
	<a href="mailto:brunocampos01@gmail.com" target="_blank"><img src="https://github.com/brunocampos01/brunocampos01/blob/main/images/email.png" width="30">
	</a>
	<a href="https://stackoverflow.com/users/8329698/bruno-campos" target="_blank"><img src="https://github.com/brunocampos01/brunocampos01/blob/main/images/stackoverflow.png" width="30">
	</a>
	<a href="https://www.linkedin.com/in/brunocampos01" target="_blank"><img src="https://github.com/brunocampos01/brunocampos01/blob/main/images/linkedin.png" width="30">
	</a>
	<a href="https://github.com/brunocampos01" target="_blank"><img src="https://github.com/brunocampos01/brunocampos01/blob/main/images/github.png" width="30"></a>
	<a href="https://medium.com/@brunocampos01" target="_blank"><img src="https://github.com/brunocampos01/brunocampos01/blob/main/images/medium.png" width="30">
	</a>
    <br/>
</p>
