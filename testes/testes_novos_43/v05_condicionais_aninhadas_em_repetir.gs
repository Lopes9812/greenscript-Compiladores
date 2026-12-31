PROGRAMA EST-AA01 {
    REPETIR(4) {
        SE (HUMIDADE(1) < 30) {
            SE (HUMIDADE(2) > 70) {
                ABRIR();
            } SENAO {              # SENAO do SE interno (zona 2)
                FECHAR();
            }
        } SENAO {                  # SENAO do SE externo (zona 1)
            PARAR();
        }
        SE (HUMIDADE(3) == 50) {   # SE sem SENAO
            ESPERAR(5);
        }
        SE (HUMIDADE(4) != 10) {
            ABRIR();
        } SENAO {
            SE (HUMIDADE(5) < 20) { REGAR(1,1); } SENAO { ESPERAR(1); }
        }
    }
}
