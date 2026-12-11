<?php 
//IP de la PC servidor de BD
define("DB_HOST",getenv("DB_HOST") ?: "localhost");
//nombre de la BD
define("DB_NAME",getenv("DB_NAME") ?: "dbventas");
//usuario de la BD
define("DB_USERNAME",getenv("DB_USERNAME") ?: "root");
//contraseña del usuario de  la BD
define("DB_PASSWORD",getenv("DB_PASSWORD") ?: "");
//definimos la codificación de los caracteres
define("DB_ENCODE","utf8");
//definimos el nombre del sistema
define("PRO_NOMBRE","coffeetime");
?>
