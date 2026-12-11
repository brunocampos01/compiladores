package syntacticTree;

import parser.*;


// Operação lógica binária: && (AND), || (OR) ou ^ (XOR)
public class LogicalNode extends ExpreNode {
    public ExpreNode expr1;
    public ExpreNode expr2;

    public LogicalNode(Token t, ExpreNode e1, ExpreNode e2) {
        super(t);
        expr1 = e1;
        expr2 = e2;
    }
}
