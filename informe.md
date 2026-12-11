# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 10/12/2026

## Resumen ejecutivo

Se compararon los 280 días registrados con el volumen total de ventas de las regiones y sucursales. Sierra concentra más días (168; 60%), pero Costa registra mayores ventas promedio por día: USD 2.212,36 frente a USD 1.588,05. En volumen total, Sierra queda ligeramente por encima con USD 266.792 frente a USD 247.784. Gerencia puede revisar qué prácticas explican el mayor promedio diario de Costa antes de decidir si conviene replicarlas.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0,60 (60%) |
| Costa | 112 | 0,40 (40%) |
| **Total** | **280** | **1,00 (100%)** |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Quito Norte | 56 | 0,20 (20%) |
| Quito Sur | 56 | 0,20 (20%) |
| Guayaquil Centro | 56 | 0,20 (20%) |
| Guayaquil Norte | 56 | 0,20 (20%) |
| Cuenca | 56 | 0,20 (20%) |
| **Total** | **280** | **1,00 (100%)** |

Las frecuencias absolutas suman **280 registros** y las relativas **1,00 (100%)**. La frecuencia cuenta los días registrados por categoría; no mide cuántos dólares se vendieron, cuántos clientes compraron ni el valor promedio por día.

## 2. Barras de días

### Días por región

![Días registrados por región](figuras/barras_dias_region.png)

Sierra aporta 168 de los 280 días (60%) y Costa 112 (40%). El título y los ejes identifican la medida; las barras parten de cero para que la diferencia de frecuencia se compare con una escala clara.

### Días por sucursal

![Días registrados por sucursal](figuras/barras_dias_sucursal.png)

Las cinco sucursales tienen 56 días registrados cada una (20% del total), por lo que este conteo no muestra diferencias entre ellas. Se usaron barras horizontales para leer mejor los nombres y una escala desde cero, con el eje expresado en días.

## 3. Días vs. volumen

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60,00% | 266.792 | 51,85% | 1.588,05 |
| Costa | 112 | 40,00% | 247.784 | 48,15% | 2.212,36 |
| **Total** | **280** | **100,00%** | **514.576** | **100,00%** | **1.837,77** |

Sierra tiene más días registrados: 168 frente a 112. Sin embargo, usando como base los **días**, Costa vende más por día: USD 2.212,36 frente a USD 1.588,05. Sierra supera a Costa en dólares totales por tener más días registrados, aunque su venta media diaria sea menor.

## 4. Barras de volumen

### Ventas por región

![Ventas totales por región](figuras/barras_volumen_region.png)

Con base en el volumen total, Sierra registra USD 266.792 (51,85%) y Costa USD 247.784 (48,15%). La escala comienza en cero y el eje indica ventas en USD; las barras se ordenan de mayor a menor para facilitar la comparación.

### Ventas por sucursal

![Ventas totales por sucursal](figuras/barras_volumen_sucursal.png)

Guayaquil Centro lidera con USD 130.917, seguida de Guayaquil Norte con USD 116.867; Cuenca registra USD 72.471. Las barras horizontales ordenadas por volumen facilitan comparar los montos y leer los nombres de las cinco sucursales.

## 5. Pasteles

### Proporción de días por región

![Proporción de días por región](figuras/pastel_dias_region.png)

Sierra representa el 60% de los días y Costa el 40%. El pastel muestra la proporción del total, pero aporta poca información adicional frente a las barras, que permiten comparar las cantidades con más facilidad.

### Proporción de ventas por sucursal

![Proporción de ventas por sucursal](figuras/pastel_volumen_sucursal.png)

Guayaquil Centro representa el 25,44% del volumen y Guayaquil Norte el 22,71%: la diferencia es de 2,73 puntos porcentuales. Con cinco porciones, comparar ángulos y tamaños es menos preciso; para comparar sucursales conviene usar las barras horizontales ordenadas por ventas.

## 6. Interpretación para gerencia

Costa vende más por día registrado: USD 2.212,36, frente a USD 1.588,05 en Sierra. Sierra, no obstante, suma más ventas totales (USD 266.792) porque reúne más días registrados (168 frente a 112). Gerencia puede investigar qué condiciones acompañan el mayor promedio diario de Costa y evaluar si son replicables, comparando resultados con la misma base de días.

