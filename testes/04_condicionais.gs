PROGRAMA EST-AA04 {
    SE (HUMIDADE(1) < 30) {
        REGAR(1,15);
    }

    SE (HUMIDADE(2)<=30) {
        REGAR(2,20);
    } SENAO {
        ESPERAR(5);
    }

    SE (HUMIDADE(3) > 60) {
        ABRIR();
    }

    SE (HUMIDADE(4) >= 70) {
        ABRIR();
    }

    SE (HUMIDADE(5) == 40) {
        ESPERAR(10);
    }

    SE (HUMIDADE(6) != 20+10) {
        FECHAR();
    }
}