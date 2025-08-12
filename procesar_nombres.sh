#!/bin/bash

# Verificar que se han proporcionado los nombres de archivo de entrada y salida
if [ $# -lt 2 ]; then
    echo "Uso: $0 <archivo_entrada> <archivo_salida>"
    exit 1
fi

# Archivo de entrada y salida
archivo_entrada="$1"
archivo_salida="$2"

# Verificar si el archivo de entrada existe
if [ ! -f "$archivo_entrada" ]; then
    echo "Error: El archivo $archivo_entrada no existe."
    exit 1
fi

# Registrar el tiempo de inicio en milisegundos
inicio=$(date +%s%3N)

# Limpiar o crear el archivo de salida
> "$archivo_salida"

# Leer cada nombre del archivo de entrada
while read -r nombre || [[ -n "$nombre" ]]; do
    # Convertir a mayúsculas y minúsculas
    mayusculas=$(echo "$nombre" | tr '[:lower:]' '[:upper:]')
    minusculas=$(echo "$nombre" | tr '[:upper:]' '[:lower:]')

    # Escribir cada variante en una línea separada en el archivo de salida
    echo "$nombre" >> "$archivo_salida"
    echo "$mayusculas" >> "$archivo_salida"
    echo "$minusculas" >> "$archivo_salida"
done < "$archivo_entrada"

# Calcular tiempo de finalización en milisegundos
fin=$(date +%s%3N)
duracion=$((fin - inicio))

# Contar las palabras generadas en el archivo de salida
palabras=$(wc -l < "$archivo_salida")

# Mostrar estadísticas
echo "Procesamiento completo."
echo "Resultados guardados en $archivo_salida"
echo "Palabras generadas: $palabras"
echo "Tiempo de ejecución: ${duracion} milisegundos"
