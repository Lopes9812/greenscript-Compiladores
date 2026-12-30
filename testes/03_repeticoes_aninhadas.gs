PROGRAMA EST-AA03 {
    REPETIR(2+3) {
        ABRIR();

        REPETIR(3*2) {
            REGAR(2,15);
            ESPERAR(10);
        }

        FECHAR();
    }

    REPETIR(0) {
        PARAR();
    }
}