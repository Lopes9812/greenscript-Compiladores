PROGRAMA EST-AA01 {
    SE (HUMIDADE(2) < 30) { REGAR(2,15); } SENAO { ESPERAR(5); }
    SE (HUMIDADE(2) <= 30) { ABRIR(); }
    SE (HUMIDADE(2)<=30) { ABRIR(); }
    SE (HUMIDADE(1) > 70) { FECHAR(); } SENAO { PARAR(); }
    SE (HUMIDADE(1) >= 70 - 10) { FECHAR(); }
    SE (HUMIDADE(3) == 50) { ESPERAR(1); }
    SE (HUMIDADE(3) != 2 * (3 + 4)) { ESPERAR(1); } SENAO
    # comentario entre o bloco do SE e o SENAO
    { ESPERAR(2); }
}
