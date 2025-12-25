para saber que bd usar se tiene que responder la "ACID"



HABLA DE FUENTE CONSISTENCIA, CONCURENCIA RECUPERACION ,



A. ATOMICIDAD  que los datos puedden ser  uno solo valor no puede ser mas de dos



C. CONSISTENCIA  que al momento de realizar consultas o agregar , simpre se tien que cumplir los datos,  y las reglas de un establecimiento



I AISLAMIENTO donde los datos a ejecutarse siempre se realizaran en orden de llegada, bloqueando a uno de las dos operaciones, capas de poder realizarlo

 

D. DURABILIDAD Que los datos tienen que ser permanentes, no ´pueden haber datos corruptos

EL ACID ES PARA BASE DE DATOS RELACIONALES como (bd tradiciconales)











**NOSQL**

PARA DATOS NOSLQ tiene que ser datos no estructurados



PERO SI TU CISTEMA NO NECESITA EL ACID ES NO RELACIONALES (para bid data)

cano que se puede usar:

en que casos no usar el nolsq:



datos financieros

datios que requierene un s¿estricti cumplimiento de ACID

datos críticos para el negocio

para LOS  nssql DE FORMA HORIZONTAL

flexibilidad, excalabillidad, alta disponibilidad, funcionalidad mejorada.



PUEDE SER ACID o BASE



TEOREMA CAP

CONSISTENCIA.

DISPONIBILIDAD.

TOLERANCIA PARCIAL A PARTICIONES.



SE JUTIFICA DOS TEORIAS CAP Y ACID SI USAMOS CUAL QUIERE GESTOR DE BASE DE DATOS.TIPOS  DE NOSQL

BASADOS EN PARES CLAVE VALOR

BASADOS EN COLUMNAS

BASADOS EN DOCUMENTOS

BASADOS EN GRAFOS

 





db.alumnos.aggregate(\[

  { $sort: { nombre: 1, nota: -1 } },{ $group: {

      \_id: "$nombre",

      nota:   { $first: "$nota" },

      materia:{ $first: "$materia" }

  }},

  { $project: { \_id: 0, nombre: "$\_id", materia: 1, nota: 1 } },

  { $sort: { nombre: 1 } }

])







db.alumnos.aggregate(\[

  { $sort: { materia: 1, nota: -1 } },{ $group: {

      \_id: "$materia",nota:   { $first: "$nota" },esa materia

      nombre: { $first: "$nombre" }}},

  { $project: { \_id: 0, materia: "$\_id", nombre: 1, nota: 1 } },

  { $sort: { materia: 1 } } ])



db.alumnos.aggregate(\[

  { $sort: { materia: 1, nota: -1 } },

  { $group: {

      \_id: "$materia",

      nota:   { $first: "$nota" },

      nombre: { $first: "$nombre" }

  }},

  { $project: { \_id: 0, materia: "$\_id", nombre: 1, nota: 1 } },

  { $sort: { materia: 1 } }

])

