### **MVP – Gestión de Clases de Gimnasio**

Este script *mvp.py* es el MVP de nuestra aplicación para mejorar la gestión de un gimnasio.

Lo que este script hace es:

* Crear la base de datos con SQLite con todas las tablas que consideramos necesarias para esta labor. Tablas como: salas, trabajadores, usuarios, clases, horarios y clases por usuario.
* Insertar algunos datos a modo de ejemplo para probar su funcionamiento.
* Mostrar en la consola un listado de todas las clases con su nombre, descripción, duración y sala.

Archivos:

* gimnasio.sql: contiene las instrucciones SQL para crear las tablas y los inserts de ejemplo.
* mvp.py: ejecuta gimnasio.sql y hace un SELECT de las clases a modo de muestra de su funcionamiento.

Cómo usarlo:

1. Tener gimnasio.sql y mvp.py en la misma carpeta.
2. Abrir la terminal en esa carpeta y ejecutar:
   python mvp.py
3. Verás en la consola el listado de clases disponibles en el gimnasio.
