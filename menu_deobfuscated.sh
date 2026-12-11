#!/usr/bin/env bash
# Versión desofuscada de menu.sh (generada automáticamente para análisis)
# No es el original ofuscado; solo referencia de la lógica.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TRANSLATOR_PY="$SCRIPT_DIR/translator.py"
declare -A cor=(
[0]="\e[0m"
[1]="\033[38;5;196m"
[2]="\033[38;5;82m"
[3]="\033[38;5;213m"
[4]="\033[38;5;99m"
[5]="\033[38;5;213m"
[6]="\033[1;36m"
[7]="\033[1;37m"
)
barra="\033[38;5;99m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"
fun_trans() {
local texto="$1"
local resultado
resultado=$(python3 "$TRANSLATOR_PY" traducir "$texto" 2>/dev/null)
if [[ -z "$resultado" ]]; then
echo "$texto"
else
echo "$resultado"
fi
}
funcao_idioma() {
python3 "$TRANSLATOR_PY" idioma
return 0
}
msg_bar() {
echo -e "$barra"
}
meu_ip() {
if [[ -e /etc/MEUIPADM ]]; then
echo "$(cat /etc/MEUIPADM)"
else
MEU_IP=$(ip addr | grep 'inet' | grep -v inet6 | grep -vE '127\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | grep -o -E '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | head -1)
MEU_IP2=$(wget -qO- ipv4.icanhazip.com 2>/dev/null)
[[ "$MEU_IP" != "$MEU_IP2" ]] && echo "$MEU_IP2" || echo "$MEU_IP"
echo "$MEU_IP2" > /etc/MEUIPADM 2>/dev/null
fi
}
actualizar() {
clear
echo -e "${cor[2]}$(fun_trans 'ACTUALIZANDO SISTEMA...')${cor[0]}"
echo -e "$barra"
apt update -y
apt upgrade -y
apt autoremove -y
apt autoclean -y
echo -e "${cor[2]}$(fun_trans 'Sistema actualizado')${cor[0]}"
echo -ne "\033[1;35m$(fun_trans 'Enter para Continuar')\033[0m" && read
}
desinstalar() {
clear
echo -e "${cor[1]}$(fun_trans '¿Está seguro de desinstalar VPS-BARBA? (s/n)')${cor[0]}"
read confirm
if [[ "$confirm" == "s" || "$confirm" == "S" ]]; then
rm -rf "$SCRIPT_DIR"
echo -e "${cor[1]}$(fun_trans 'VPS-BARBA ha sido desinstalado')${cor[0]}"
exit 0
fi
}
control_usuarios() {
clear
echo -e "${cor[2]}$(fun_trans 'CONTROL DE USUARIOS CONECTADOS')${cor[0]}"
echo -e "$barra"
echo -e "${cor[3]}$(fun_trans 'Usuarios conectados'):${cor[0]}"
who
echo -e "$barra"
echo -e "${cor[3]}$(fun_trans 'Usuarios logueados'):${cor[0]}"
w
echo -e "$barra"
echo -e "${cor[3]}$(fun_trans 'Últimos accesos'):${cor[0]}"
last -n 10
echo -e "$barra"
echo -e "${cor[3]}$(fun_trans 'Intentos fallidos'):${cor[0]}"
lastb -n 5 2>/dev/null || echo -e "${cor[1]}$(fun_trans 'No hay datos')${cor[0]}"
echo -ne "\033[1;35m$(fun_trans 'Enter para Continuar')\033[0m" && read
}
auto_inicio() {
clear
echo -e "${cor[2]}$(fun_trans 'AUTO-INICIO DEL SCRIPT')${cor[0]}"
echo -e "$barra"
if [[ ! -f /etc/init.d/vps-barba ]]; then
cat > /etc/init.d/vps-barba << EOF
$SCRIPT_DIR/menu
EOF
chmod +x /etc/init.d/vps-barba
update-rc.d vps-barba defaults 2>/dev/null
echo -e "${cor[2]}$(fun_trans 'Auto-inicio activado')${cor[0]}"
else
update-rc.d vps-barba remove 2>/dev/null
rm /etc/init.d/vps-barba
echo -e "${cor[1]}$(fun_trans 'Auto-inicio desactivado')${cor[0]}"
fi
echo -ne "\033[1;35m$(fun_trans 'Enter para Continuar')\033[0m" && read
}
creditos() {
clear
echo -e "$barra"
echo -e "${cor[2]}   VPS-BARBA${cor[0]}"
echo -e "${cor[6]}   $(fun_trans 'Script de administración para VPS')${cor[0]}"
echo -e "$barra"
echo -e "${cor[3]}$(fun_trans 'Autor'): JORGE BARBA${cor[0]}"
echo -e "${cor[3]}$(fun_trans 'Versión'): 3.0${cor[0]}"
echo -e "${cor[3]}$(fun_trans 'Funcionalidades'):${cor[0]}"
echo -e "${cor[6]}  • $(fun_trans 'Gestión de usuarios')${cor[0]}"
echo -e "${cor[6]}  • $(fun_trans 'Administración de servicios')${cor[0]}"
echo -e "${cor[6]}  • $(fun_trans 'Herramientas del sistema')${cor[0]}"
echo -e "${cor[6]}  • $(fun_trans 'Optimización del sistema')${cor[0]}"
echo -e "${cor[6]}  • $(fun_trans 'Traducción multi-idioma')${cor[0]}"
echo -e "$barra"
echo -ne "\033[1;35m$(fun_trans 'Enter para Continuar')\033[0m" && read
}
while true; do
clear
echo -e "$barra"
echo -e "${cor[1]}[${cor[2]}~${cor[1]}]${cor[2]} \033[3m$(fun_trans 'ADMINISTRADOR') ${cor[3]} VPS-BARBA${cor[0]}"
echo -e "$barra"
echo -e "${cor[1]}[${cor[2]}01${cor[1]}]⇨${cor[6]} $(fun_trans 'GESTIONAR USUARIOS')\033[0m"
echo -e "${cor[1]}[${cor[2]}02${cor[1]}]⇨${cor[6]} $(fun_trans 'HERRAMIENTAS')\033[0m"
echo -e "${cor[1]}[${cor[2]}03${cor[1]}]⇨${cor[6]} $(fun_trans 'ADMINISTRADOR DE SERVICIOS')\033[0m"
echo -e "${cor[1]}[${cor[2]}04${cor[1]}]⇨${cor[6]} $(fun_trans 'ACTUALIZAR')\033[0m"
echo -e "${cor[1]}[${cor[2]}05${cor[1]}]⇨${cor[6]} $(fun_trans 'DESINSTALAR VPS BARBA')\033[0m"
echo -e "${cor[1]}[${cor[2]}06${cor[1]}]⇨${cor[6]} $(fun_trans 'CONTROL DE USUARIOS')\033[0m"
echo -e "${cor[1]}[${cor[2]}07${cor[1]}]⇨${cor[6]} $(fun_trans 'CAMBIAR IDIOMA')\033[0m"
echo -e "${cor[1]}[${cor[2]}08${cor[1]}]⇨${cor[6]} $(fun_trans 'AUTO-INICIO')\033[0m"
echo -e "${cor[1]}[${cor[2]}09${cor[1]}]⇨${cor[6]} $(fun_trans 'CREDITOS DEL SCRIPT')\033[0m"
echo -e "$barra"
echo -e "${cor[1]}[${cor[2]}00${cor[1]}]⇨${cor[7]} $(fun_trans 'SALIR')\033[0m"
echo -e "$barra"
echo -ne "\033[1;33m$(fun_trans 'Seleccione una Opcion'):\033[0m"
read selection
case ${selection} in
0) exit 0 ;;
1) source "$SCRIPT_DIR/user" ;;
2) source "$SCRIPT_DIR/herramientas" ;;
3) source "$SCRIPT_DIR/servicios" ;;
4) actualizar ;;
5) desinstalar ;;
6) control_usuarios ;;
7) funcao_idioma ;;
8) auto_inicio ;;
9) creditos ;;
*) ;;
esac
done
