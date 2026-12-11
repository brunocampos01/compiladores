# Relatório Analisador Sintático X+++

## Equipe
14104255 - Bruno Aurélio Rôzza de Moura Campos<br/>
14101370 - Fabiano Pereira de Oliveira<br/>
14101383 - Laís Ferrigo Perazzolo<br/>
14101398 - Thary Correia<br/>

## Papéis no Desenvolvimento
Houve 3 encontros com **todos** os membros participando do desenvolvimento da segunda parte do trabalho.


## Alterações que foram realizadas sobre o projeto sugerido nos capítulos 4 e 5 de Delamaro (2004)

- Adicionado configuração de saída na geração dos arquivos

```java
OUTPUT_DIRECTORY = "parser";
```

- Criação do método `accessOperation()` com os tipos de acesso

```java
void accessOperation(RecoverySet g) throws ParseEOFException : {} {
    // Os qualificadores de acesso devem ser opcionais
   try{
        [<PUBLIC> | <PRIVATE> | <PROTECTED>]
   } catch (ParseException e) {
        consumeUntil(g, e, "typeOperation");
   }
}
```

- Criação do método `typeOperation()` que define a tipagem primitiva

```java
void typeOperation(RecoverySet g) throws ParseEOFException : {} {
    // Tipos de variáveis e literais
   try{
        <INT> | <STRING> | <BYTE> | <SHORT> | <LONG> | <FLOAT>
   } catch (ParseException e) {
        consumeUntil(g, e, "typeOperation");
   }
}
```

- Alterado método `vardecl()`
    - Adicionado token opcional `[<FINAL>]`
    - adicionado `typeOperation()` e `accessOperation()`
    - Adicionado atribuição de valor à uma variável `[<ASSIGN> factor()]`

```java
void vardecl(RecoverySet g) throws ParseEOFException : {} {
    try{
        [<FINAL>]   // variavel pode ser ou não FINAL
        (accessOperation(g) (typeOperation(g) | <IDENT>))
        <IDENT>
        (<LBRACKET> <RBRACKET>)*
        (<COMMA> <IDENT> ( <LBRACKET> <RBRACKET>)* )*
        [<ASSIGN> factor()]     // Atribuição de valor à uma variável
    } catch (ParseException e) {
        consumeUntil(g, e, "vardecl");
    }
}
```

- Alterado método `methoddecl()`
    - Adicionado `typeOperation()` e `accessOperation()`

```java
void methoddecl(RecoverySet g) throws ParseEOFException : {} {
    try {
        (accessOperation(g) (typeOperation(g) | <IDENT>))
        (<LBRACKET> <RBRACKET>)*
        <IDENT> methodbody(g)
    } catch (ParseException e) {
       consumeUntil(g, e, "methoddecl");
    }
}
```

- Alterado método `paramlist()`
    - Adicionado `typeOperation()` e `accessOperation()`

```java
void paramlist(RecoverySet g) throws ParseEOFException : {} {
    try {
        [
            (accessOperation(g) (typeOperation(g) | <IDENT>))
            <IDENT>
            (<LBRACKET> <RBRACKET>)*
            (<COMMA> (typeOperation(g) | <IDENT>) <IDENT> (<LBRACKET> <RBRACKET>)* )*
        ]
    } catch (ParseException e) {
       consumeUntil(g, e, "paramlist");
    }
}
```

- Alterado método `numexpr()`
    - Adicionado tokens  `<STAR> | <SLASH> | <REM>` 

```java
void numexpr(RecoverySet g) throws ParseEOFException : {} {
    try {
        logicalOp(g) ((<PLUS> | <MINUS> | <STAR> | <SLASH> | <REM> ) logicalOp(g))*
    } catch (ParseException e) {
        consumeUntil(g, e, "numexpr");
    }
}
```

- Criado método `logicalOp()`

```java
void logicalOp(RecoverySet g) throws ParseEOFException : {} {
    try {
        unaryexpr(g) (( <OR> | <AND> | <XOR> ) unaryexpr(g))*
    } catch (ParseException e) {
        consumeUntil(g, e, "logicalOp");
    }
}
```

- Alterado método `unaryexpr()`
    - Adicionado token `NOT`

```java
void unaryexpr(RecoverySet g) throws ParseEOFException : {} {
    try {
        [(<PLUS> | <MINUS> | <NOT>)] factor()
    } catch (ParseException e) {
        consumeUntil(g, e, "unaryexpr");
    }
}
```

- Alterado método `vardecl()`
    - Adicionado `<long_constant>`, `<short_constant>` e `<float_constant>`

```java
void factor() throws ParseEOFException : {} {
    (
        <int_constant>
        | <string_constant>
        | <long_constant>
        | <short_constant>
        | <float_constant>
        | <null_constant>
        | lvalue(null)
        | <LPAREN> expression(null) <RPAREN>
    )
}
```

#### Comandos utilizados
```bash
sudo apt install javacc   # ou baixe o JavaCC 7.0.10
```

- Geração do parser 
```bash
javacc -GRAMMAR_ENCODING=UTF-8 "parser/langX+++.jj"
# no Windows, para gerar os arquivos em UTF-8:
# java -Dfile.encoding=UTF-8 -cp javacc.jar javacc -GRAMMAR_ENCODING=UTF-8 "parser/langX+++.jj"
```

- Geração dos arquivos `.class` 
```bash
javac -encoding UTF-8 parser/langX.java
```

- Testes
```bash
java parser.langX testes_e_logs/teste_com_erro_classbody.x
java parser.langX testes_e_logs/teste_expressoes_logicas.x
```

- Debug Analisador Sintático
```bash
java parser.langX -debug_AS testes_e_logs/debugAS.x
```

#### Notas
- O arquivo `langX+++.jj` foi indentado com 4 espaços,
- Todo o trabalho foi versionado usando a ferramenta git,
- Encoding dos arquivos: UTF-8

## Correções posteriores
Os trechos acima são a versão original da entrega. Correções feitas depois
(veja `parser/langX+++.jj` para o código atual; `accessOperation()` e `logicalOp()`
foram substituídos por `modifiers()` e por `orexpr()`/`xorexpr()`/`andexpr()`/`relexpr()`/`term()`):

- Precedência dos operadores corrigida (da menor para a maior): `||`, `^`, `&&`, relacionais,
  `+ -`, `* / %`, unários. Antes `1 + 2 * 3` era lido como `(1 + 2) * 3` e
  `a < b && c < d` dava erro sintático.
- Métodos com qualificador (`public int f()`) eram confundidos com variáveis quando a classe não
  tinha construtor: o `LOOKAHEAD(3)` foi trocado por um lookahead sintático.
- Cada variável de uma declaração pode ter valor inicial (expressão ou `new`):
  `int a[] = new int[3], b = 1 * 2, c;`.
- `final` e o qualificador de acesso podem vir em qualquer ordem (`public final int x;`),
  e todos os parâmetros aceitam os mesmos qualificadores.
- Conjuntos `First` da recuperação de erros incluem os novos tipos e qualificadores.
- Arquivo que não começa com `class` gera erro sintático em vez de uma exceção não tratada.
- Literais numéricos: `short_constant` era idêntico ao inteiro decimal e nunca era reconhecido;
  `long` usava o sufixo `F` (de float); hexadecimais não aceitavam os dígitos 8 e 9; não havia literal `byte`.
  Agora: `10L` (long), `3S` (short), `7Y` (byte), `1.5`/`2.5F`/`10F` (float), `0FFh`/`19h` (hexa).
- `&` e `|` isolados são erros léxicos, sem engolir o operador vizinho (`a &&& b` = `a && b` + erro em `&`).
- Comentário `/*` sem fechamento e string sem fechamento no fim do arquivo agora geram erro léxico.
- `java parser.langX` sem argumentos mostra o uso em vez de lançar `ArrayIndexOutOfBoundsException`.
- Saídas esperadas dos testes em `testes_e_logs/expected/`; rode `./run_tests.sh` na raiz.
