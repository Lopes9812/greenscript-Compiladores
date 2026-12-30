# Primeiro programa
PROGRAMA EST-AA06 {
    LIGAR(EST-AA06);# Ligar a estufa
    ABRIR();

    ESPERAR(10);
    FECHAR();
}PROGRAMA EST-AB07 {
    SE (HUMIDADE(2)<=30) {
        REGAR(2,15);
    }# Comentario entre SE e SENAO
    SENAO {
        ESPERAR(5);
    }
}

# Terceiro programa
PROGRAMA EST-CD08{DESLIGAR();}

# Fim do ficheiro