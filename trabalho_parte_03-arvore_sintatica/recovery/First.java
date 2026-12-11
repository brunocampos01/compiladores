package recovery;

import parser.*;


public class First { //implementa os conjuntos first p/ alguns n.terminais

    static public final RecoverySet methoddecl = new RecoverySet();
    static public final RecoverySet vardecl = new RecoverySet();
    static public final RecoverySet classlist = new RecoverySet();
    static public final RecoverySet constructdecl = new RecoverySet();
    static public final RecoverySet statlist = new RecoverySet();
    static public final RecoverySet program = classlist;

    // tokens que podem iniciar um tipo ou um qualificador
    static private final int[] typesAndModifiers = {
        langXConstants.INT, langXConstants.STRING, langXConstants.BYTE,
        langXConstants.SHORT, langXConstants.LONG, langXConstants.FLOAT,
        langXConstants.IDENT, langXConstants.FINAL, langXConstants.PUBLIC,
        langXConstants.PRIVATE, langXConstants.PROTECTED
    };

    static {
        for (int t : typesAndModifiers) {
            methoddecl.add(t);
            vardecl.add(t);
        }

        classlist.add(langXConstants.CLASS);

        constructdecl.add(langXConstants.CONSTRUCTOR);

        statlist.addAll(vardecl);
        statlist.add(langXConstants.IDENT); // first do atribstat
        statlist.add(langXConstants.PRINT);
        statlist.add(langXConstants.READ);
        statlist.add(langXConstants.RETURN);
        statlist.add(langXConstants.SUPER);
        statlist.add(langXConstants.IF);
        statlist.add(langXConstants.FOR);
        statlist.add(langXConstants.LBRACE);
        statlist.add(langXConstants.BREAK);
        statlist.add(langXConstants.SEMICOLON);
    }
}
