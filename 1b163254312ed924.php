<?php
/**
 * Función para validar un correo electrónico
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usar filter_var con el filtro FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
/*
if (validarEmail('ejemplo@dominio.com')) {
    echo "El correo es válido.";
} else {
    echo "El correo no es válido.";
}
*/
?>