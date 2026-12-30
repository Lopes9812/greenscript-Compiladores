PROGRAMA EST-AA05 {
    REPETIR(3) {
        SE (HUMIDADE(1) < 40) {
            SE (HUMIDADE(2) < 30) {
                REGAR(2,15);
            } SENAO {
                ESPERAR(5);
            }
        } SENAO {
            ABRIR();
            ESPERAR(10);
            FECHAR();
        }
    }
}