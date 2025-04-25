- La implementación de indentar sobre la que hacen la demostración tiene que ser igual a la que entregaron en el TP. La que entregaron está bien, no hace falta hacer nada especial cuando no se cumple la precondición. En particular la precondición no tiene que hacer que cambien la implementación que tenían, porque estamos tratando de ver que el código que escribieron justamente cumple la propiedad.

- FD0, FD1 y FD2 no son ecuaciones distintas, en este caso hay una única ecuación que define foldDoc. Sí puede ser necesario un paso justificado por el uso del case, análogo a como sería en el caso de un if. Esto hay que corregirlo en todos los lugares donde justifican con FD0, FD1 y FD2.

- No mencionan que los enteros tienen que ser positivos en la demo general. Para que la demostración sea rigurosa, tienen que tomar en cuenta esta restricción. Puede modelarse con una implicación, por ejemplo ∀k :: Int. k >= 0 => ...

- Definición de P: falta cuantificar n y m.

- El esquema de inducción justo después de la definición de P no está bien planteado. k es un entero, qué pasa con s?, y están mezclando lenguaje natural con el formalismo.

- La demostración de los lemas se complicó demasiado. No es necesario separar en casos, además de que no está justificado (habría que plantear un lema de generación para Doc). Reescriban estas demostraciones, tomando en cuenta lo que dije arriba acerca de FD0, FD1 y FD2. Vean que pueden aplicar directamente la definición de indentar.


____

En general: no agregaron tests para el ejercicio 1 ni para el ejercicio 5.

 

ej3) La precondición está al revés, debería ser con >=. Cuando dicen "Si se trata de restarle valor", se refieren a si i < 0? En ese caso no importa lo que pase porque no se cumple la precondición del enunciado.

 

ej5) pueden reemplazar p por _

 

Tienen tiempo hasta el 30 de mayo para la reentrega de la demo, no duden en consultar si tienen preguntas.