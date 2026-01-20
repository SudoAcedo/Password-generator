#!/bin/bash

archivo="contraseñas.txt"

while true; do
    echo "====== Generador de contraseñas ======"
    echo "1. Generar una contraseña"
    echo "2. Salir"
    read -p "Elija una opción:" opcion


    case $opcion in
        1)
        #Pedir al usuario la longitud de su contraseña
            read -p "Introduce una longitud de contraseña (8-32): " longitud
            if [[ ! $longitud =~ ^[0-9]+$ ]] || [[ $longitud -lt 8 ]] || [[ $longitud -gt 32 ]]; then
                echo "❌ ERROR. Introduce un número válido (8-32)"
                continue
            fi

            read -rp "¿Incluir mayúsculas? (s/n): " mayusculas
            read -rp "¿Incluir números? (s/n): " numeros
            read -rp "¿Incluir caracteres especiales ? (s/n): " especiales

            if [[ $mayusculas != "s" && $numeros != "s" && $especiales != "s" ]]; then
                echo "❌ ERROR. Debes incluir al menos una opcion"
                continue
            fi

            #Generar los caracteres que va a tener mi motor de contraseñas

            caracteres+="abcdefghijklmnñopqrstuvwxyz"

            if [[ $mayusculas == "s" ]]; then
                caracteres+="ABCDEFGHIJKLMNÑOPQRSTUVWXYZ"
            fi

            if [[ $numeros == "s" ]]; then
                caracteres+="0123456789"
            fi

            if [[ $especiales == "s" ]]; then
                caracteres+="!@#%()?¿´¡^*[]{}"
            fi

            #Generar el motor de contraseñas

            password=""

            for (( i=0; i<$longitud; i++ )); do

                rand=$(( RANDOM % ${#caracteres}))
                password+="${caracteres:$rand:1}"

            done

            echo "🔐 La contraseña ha sido generada. Tu contraseña es: $password"

            echo "$password" >> $archivo
        ;;

        2)
            echo "Saliendo del sistema..."
            exit 0
        ;;

        *)
        echo "❌ Opción no válida, introduce una opcion válida"
        ;;
    esac
done     