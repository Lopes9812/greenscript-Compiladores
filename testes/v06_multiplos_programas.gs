# varios programas seguidos, comentarios e separadores variados
PROGRAMA EST-AA01 { LIGAR(EST-AA01); }PROGRAMA EST-BB02 {
	LIGAR(EST-CC03);   # id diferente do cabecalho: nao e erro neste trabalho
	DESLIGAR();
}


   PROGRAMA    EST-CC03   {   ABRIR();   FECHAR();   }   # fim
# ultimo comentario
