<?php

function validarEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// $correo = "ejemplo@dominio.com";
// if (validarEmail($correo)) {
//     echo "El correo es válido.";
// } else {
//     echo "El correo no es válido.";
// }