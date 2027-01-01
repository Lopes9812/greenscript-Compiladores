PROGRAMA EST-ZZ99 {
    REPETIR(3) {
        ABRIR();
        REPETIR(2 + 1) {
            ESPERAR(5);
            REPETIR(0) {
                FECHAR();
            }
        }
        PARAR();
    }
}
