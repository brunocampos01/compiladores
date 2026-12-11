package syntacticTree;

import parser.*;


public class VarNode extends ExpreNode {
    public int dim;
    public ExpreNode init;  // valor inicial na declaração (ou null)

    public VarNode(Token t) {
        super(t);
        dim = 0;
    }

    public VarNode(Token t, int k) {
        super(t);
        dim = k;
    }

    public VarNode(Token t, int k, ExpreNode i) {
        super(t);
        dim = k;
        init = i;
    }
}
