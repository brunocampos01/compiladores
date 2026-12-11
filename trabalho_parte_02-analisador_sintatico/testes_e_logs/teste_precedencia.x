// Precedência dos operadores (da menor para a maior):
// || , ^ , && , relacionais , + - , * / % , unários
class TestePrecedencia {
    int x = 1 + 2 * 3 - 4 % 2;

    void testa(int a, int b, int c, int d, int e, int f) {
        if (a < b && c < d || !e ^ f)
            x = (1 + 2) * 3;
        print a / b + c * d;
    }
}
