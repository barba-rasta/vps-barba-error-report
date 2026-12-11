# Detalle de Errores Encontrados en VPS-BARBA

## Error 1: Inconsistencia de nombres (Alta severidad)

**Ubicación**: `menu.sh` (después de deobfuscación)

```bash
1) source "$SCRIPT_DIR/user" ;;
2) source "$SCRIPT_DIR/herramientas" ;;
3) source "$SCRIPT_DIR/servicios" ;;
```

**Archivos reales**:
- `user.sh`
- `herramientas.sh`
- `servicio.sh`  ← singular, no "servicios"

**Impacto**: El menú principal no puede cargar los sub-scripts a menos que el instalador cree enlaces simbólicos.

**Solución sugerida**:
```bash
# En install.sh o al final de cada script
ln -sf "$SCRIPT_DIR/user.sh" "$SCRIPT_DIR/user"
ln -sf "$SCRIPT_DIR/herramientas.sh" "$SCRIPT_DIR/herramientas"
ln -sf "$SCRIPT_DIR/servicio.sh" "$SCRIPT_DIR/servicios"
# o cambiar los source a los nombres con .sh
```

## Error 2: install.sh ausente

**Ubicación**: `instalacion.sh`

```bash
exec bash "$SCRIPT_DIR/install.sh" "$@"
```

El archivo `install.sh` no está presente en los archivos entregados. La instalación no puede completarse.

## Error 3: Lanzamiento del worker de verificación

**Ubicación**: `user.sh` → función `start_verification`

```bash
nohup "$SCRIPT_DIR/user" verificar-worker >/dev/null 2>&1 &
```

Si el script se invoca como `user.sh` (o se copia solo como tal), el worker no arranca.

## Error 4: Ofuscación en herramientas.sh

El archivo `herramientas.sh` (125 KB) está completamente ofuscado con el patrón:

```
z="
";Var1='frag';Var2='mento';...
eval "$Var1$Var2$..."
```

Esto impide:
- Revisión de código
- Corrección de bugs
- Análisis de seguridad confiable

Se recomienda desofuscar y versionar el código limpio.

## Error 5: Dependencias no verificadas

Varias funciones asumen que existen comandos sin comprobar:

- `lastb` (intentos fallidos de login)
- `lsof` (listado de puertos)
- `trans` (translate-shell para idiomas)
- `python3` + translator.py

## Error 6: Posible race condition / PID file

En `user.sh` el archivo `/tmp/vps_barba_verify.pid` se usa para controlar el proceso de verificación. No hay limpieza robusta en caso de crash, y múltiples instancias podrían arrancar.

## Error 7: Hardcoded paths y distro

Muchas rutas asumen Ubuntu/Debian (`/etc/default/dropbear`, `apt-get`, `systemctl`). En otras distros fallará silenciosamente o con errores confusos.

## Prioridad de corrección recomendada

1. Arreglar nombres de source / crear symlinks
2. Incluir install.sh completo
3. Desofuscar herramientas.sh y menu.sh
4. Mejorar manejo de errores y dependencias
5. Convertir el verificador de usuarios en un servicio systemd

---
Generado automáticamente a partir del análisis de los scripts adjuntos.
