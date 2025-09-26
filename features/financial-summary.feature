# language: es

Característica: Resumen Financiero
  Como usuario del sistema financiero
  Quiero poder obtener un resumen de mis transacciones
  Para tomar mejores decisiones financieras

  Escenario: Calcular balance con transacciones mixtas
    Dado que tengo las siguientes transacciones:
      | description | amount | type    |
      | Salary     | 5000   | income  |
      | Rent       | 1500   | expense |
      | Freelance  | 2000   | income  |
      | Groceries  | 300    | expense |
    Cuando proceso el resumen financiero con umbral 1000
    Entonces el balance debe ser 5200
    Y el total de transacciones debe ser 4
    Y el promedio de ingresos debe ser 3500
    Y el promedio de gastos debe ser 900
    Y debo tener 3 transacciones grandes

  Escenario: Manejar array vacio
    Dado que no tengo transacciones
    Cuando proceso el resumen financiero
    Entonces el balance debe ser 0
    Y el total de transacciones debe ser 0
    Y el promedio de ingresos debe ser 0
    Y el promedio de gastos debe ser 0
    Y no debo tener transacciones grandes

  Escenario: Error con entrada invalida
    Dado que tengo una entrada invalida
    Cuando intento procesar el resumen financiero
    Entonces debe lanzar un error

