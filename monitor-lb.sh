BALANCEADOR="http://<ip-load-balancer>"
ITERACIONES=10
RUTA="/health"

echo "Probando balanceador: $BALANCEADOR$RUTA"
echo "----------------------------------------"

for i in $(seq 1 $ITERACIONES); do
  RESPUESTA=$(curl -s "$BALANCEADOR$RUTA")
  if [[ -n "$RESPUESTA" ]]; then
    echo "Petición $i → $RESPUESTA ejecutado"
  else
    echo "Petición $i → No se pudo identificar servidor"
  fi
  sleep 1
done
