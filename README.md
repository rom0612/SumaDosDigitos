# Suma de Dos Dígitos Decimales (0–9) en Ensamblador IA-32

**Materia:** Estructura y Programación de computadoras 
**Evaluación:** Primer Examen Parcial – Parte VI (Variante A)

## Integrantes del equipo
* León Lugo Ximena
* López Rocha Andrés David
* Román Ramos María Fernanda

---

## Descripción del proyecto
Este programa está desarrollado en lenguaje ensamblador para arquitectura **IA-32**. Su objetivo es leer dos dígitos decimales individuales (en el rango de `0` a `9`) ingresados por teclado mediante llamadas al sistema de Linux (`int 0x80`), validar que sean caracteres numéricos válidos, convertirlos de su representación ASCII a valores enteros, calcular su suma y mostrar el resultado decimal en pantalla (manejando correctamente tanto resultados de uno como de dos dígitos).

---

## Requisitos e instrucciones de compilación y ejecución

Para ensamblar, enlazar y ejecutar el programa se requiere un entorno Linux (o **WSL** en Windows) con `nasm` y `binutils` instalados.

### 1. Instalación de herramientas (en Ubuntu/Debian o WSL)
```bash
sudo apt update && sudo apt install -y nasm binutils
```

### 2. Ensamblar el código fuente
Genera el archivo objeto en formato ELF de 32 bits:
```bash
nasm -f elf32 suma.asm -o suma.o
```

### 3. Enlazar el archivo objeto
Crea el ejecutable de 32 bits:
```bash
ld -m elf_i386 suma.o -o suma
```

### 4. Ejecutar el programa
```bash
./suma
```

---

## Funcionamiento y uso de registros (IA-32)

El programa interactúa directamente con el kernel de Linux mediante la interrupción `int 0x80`:

* **Entrada y salida (`sys_read` y `sys_write`):**
  * `EAX`: Número de llamada al sistema (`3` para lectura `sys_read`, `4` para escritura `sys_write`, `1` para finalizar `sys_exit`).
  * `EBX`: Descriptor de archivo (`0` para entrada estándar `stdin`, `1` para salida estándar `stdout`, o código de retorno al salir).
  * `ECX`: Dirección de memoria del búfer o mensaje (`msg1`, `buf1`, `resultado`, etc.).
  * `EDX`: Cantidad de bytes a leer o escribir.
* **Validación y operación aritmética:**
  * `AL` y `BL`: Almacenan temporalmente los caracteres ASCII leídos (`'0'`–`'9'`). Se valida el rango mediante `cmp` y se resta `'0'` (`0x30`) para obtener el valor numérico real.
  * `EAX` y `EBX`: Almacenan los valores enteros extendidos (`movzx`) para realizar la suma con `add eax, ebx`.
* **Conversión a texto (ASCII):**
  * `ECX`, `EAX` y `EDX`: Se utiliza `div ecx` (con `ECX = 10`) para separar las decenas (cociente en `EAX`) y las unidades (residuo en `EDX`), sumando `'0'` a cada dígito antes de imprimirlo.

---

## Casos de prueba realizados

| # | Entrada 1 | Entrada 2 | Resultado esperado | Resultado obtenido | Descripción del caso |
| :-: | :---: | :---: | :---: | :---: | :--- |
| **1** | `3` | `4` | `7` | `7` | Suma básica de un solo dígito |
| **2** | `7` | `8` | `15` | `15` | Suma con resultado de dos dígitos |
| **3** | `0` | `0` | `0` | `0` | Caso límite inferior (`0 + 0`) |
| **4** | `9` | `9` | `18` | `18` | Caso límite superior (`9 + 9`) |
| **5** | `a` | — | Mensaje de error | `Error: Entrada invalida...` | Validación ante carácter no numérico |