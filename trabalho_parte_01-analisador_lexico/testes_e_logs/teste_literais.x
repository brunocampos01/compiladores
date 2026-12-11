// Literais: int (decimal, octal, hexa, binário), long, short, byte e float
class TesteLiterais {
    void literais() {
        a = 10;
        b = 17o;
        c = 0FFh;
        d = 19h;
        e = 101b;
        f = 10L;
        g = 3S;
        h = 7Y;
        i = 1.5;
        j = 2.5F;
        k = 10F;
    }
}

// operadores: && e || são válidos; & e | isolados são erros léxicos
x = a &&& b || c | d;
