# Expressoes aritmeticas, subtracao sem espacos e ESPERAR
PROGRAMA EST-AB12 {
    AQUECER(20 + 4);
    AQUECER(2 + 3 * 4);          # 2 + (3 * 4)
    AQUECER(1000);               # limites nao sao verificados
    ESPERAR(10-2);               # subtracao sem espacos
    ESPERAR(8-3-1);              # (8 - 3) - 1
    ESPERAR((2 + 3) * 4);
    ESPERAR(0-5);                # valor nao e avaliado
    REGAR(2, 15 * 2);
    REGAR(1+1,2-1);
    ESPERAR(((7)));
}
