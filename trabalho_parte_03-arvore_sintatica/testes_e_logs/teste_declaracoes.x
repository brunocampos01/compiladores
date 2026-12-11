// Declarações: arrays, valores iniciais e qualificadores em qualquer ordem
class TesteDeclaracoes {
    int a[] = new int[3], b = 1 * 2, c;
    final public int d;
    public final string e = "texto";
    int m[][];

    public int metodo(final int p, int q[]) {
        int v[];
        int w = p + 1, z = q[0];
        return w;
    }

    private int[] outro() {
        return null;
    }
}
