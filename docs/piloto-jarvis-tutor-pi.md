# Piloto: conversar con Jarvis Tutor desde Pi

**Borrador para el profesor, 26/11/2026.** Pendiente de prueba autenticada con
una cuenta de alumno, una reserva real y un equipo de alumnado. No distribuir
como guía definitiva hasta verificar instalación, conversación e integración.

## Preparación de la prueba

1. Crear una cuenta de prueba de alumno propia, asignada al grupo que se vaya a
   reservar. Confirmar recepción del correo, activación e inicio de sesión.
2. Crear en Jarvis una reserva activa para ese grupo, en modo **Tutor**, para
   el horario de la prueba. La política documentada exige reserva para alumnado;
   comprobar su funcionamiento real, incluidos grupo y horario.
3. Entrar en https://jarvis.ieshlanz.es con esa cuenta y localizar **Mi Key**.
   La clave API es personal y distinta de la contraseña. No enviarla por chat,
   compartirla, proyectarla ni guardarla en repositorios.

## Pi y su conexión

En el equipo de prueba se ha detectado Pi 1.5.2. En un equipo de alumno aún
hay que verificar Node, la instalación del cliente, la conectividad y la
compatibilidad. El paquete documentado por esa versión es
`@earendil-works/pi-coding-agent`; requiere Node 22.19 o posterior. Su README
ofrece `npm install -g --ignore-scripts @earendil-works/pi-coding-agent`, que
modifica la instalación global del usuario: no se ha ejecutado ni validado para
el alumnado. La instalación definitiva se decidirá y documentará tras el piloto.
No ejecutar instaladores descargados sin revisión.

La documentación local de Pi describe `~/.pi/agent/models.json` para conectar
un proveedor compatible con OpenAI. Para una instalación **nueva**, sin archivo
previo, la configuración candidata es la siguiente (el archivo no contiene la
clave):

```json
{
  "providers": {
    "jarvis": {
      "baseUrl": "https://jarvis.ieshlanz.es/v1",
      "api": "openai-completions",
      "apiKey": "${JARVIS_API_KEY}",
      "models": [
        { "id": "jarvis-tutor", "name": "Jarvis Tutor", "contextWindow": 40960, "maxTokens": 2048 }
      ]
    }
  }
}
```

Los límites reflejan la ficha del servicio del 20/11; no se han contrastado en
esta prueba. Si el archivo ya existe, **no sobrescribirlo**: conservar copia y
combinar la entrada con la configuración existente. La compatibilidad del
cliente con el gateway, el modelo y la reserva aún debe comprobarse.

En Bash, para introducir la clave sin escribirla en el historial, desde una
terminal privada y sin proyectar la pantalla:

```bash
read -rs -p 'Clave API de Jarvis: ' JARVIS_API_KEY; printf '\n'
export JARVIS_API_KEY
pi --provider jarvis --model jarvis-tutor --no-tools --no-extensions --no-session
unset JARVIS_API_KEY
```

Pegar la clave y pulsar Enter. En Pi preguntar algo sencillo y después hacer una
segunda pregunta relacionada para comprobar la continuidad de la conversación.
`--no-tools` desactiva las herramientas; `--no-extensions` evita cargar
extensiones; `--no-session` evita guardar esa sesión. Esto es una prueba de
chat, no una garantía de aislamiento de todo el equipo. Al salir de Pi se
borra la variable de esa terminal con `unset`. No pegar la clave en comandos,
archivos del proyecto ni en este documento.

## Después del piloto

- Verificar que la respuesta llega, mantiene el contexto y sigue el enfoque de
  tutor; anotar errores sin guardar credenciales ni datos del alumnado.
- Confirmar en registros administrativos el modelo aplicado y verificar que una
  cuenta sin reserva activa no puede usar el servicio, si procede.
- Comprobar que el selector de `entorno-dev --ia` arranca Pi con el modelo y
  las opciones deseadas. Actualmente selecciona Pi, pero no se ha verificado
  que aplique `--no-tools`, `--no-extensions` ni la clave de esta prueba.
- Probar instalación en la plataforma real del aula, cierre de sesión,
  revocación y un pequeño grupo antes de darla por válida para toda la clase.
- La reserva y las instrucciones pedagógicas guían el modelo; no garantizan
  que nunca dé una solución completa. Revisar las respuestas.
