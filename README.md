# 📊 Análisis del Comportamiento de Compra del Cliente
**Stack Tecnológico:** Python, SQL (SQL Server / PostgreSQL), Power BI, Gamma

---

## 📝 Descripción General
Este proyecto analiza el comportamiento de compra de los clientes utilizando datos transaccionales de **3,900 compras** en diversas categorías de productos. El objetivo es obtener información clave sobre patrones de gasto, segmentos de clientes, preferencias de productos y comportamiento de suscripción para orientar decisiones empresariales estratégicas.

---

## 🗃️ Resumen del Conjunto de Datos

*   **Volumen:** 3,900 filas | 18 columnas.
*   **Variables demográficas:** Edad, género, ubicación y estado de la suscripción.
*   **Detalles de compra:** Artículo, categoría, importe, temporada, talla y color.
*   **Comportamiento del consumidor:** Descuentos aplicados, uso de códigos promocionales, historial de compras, frecuencia, valoración de reseñas y tipo de envío.
*   **Calidad de datos:** Se detectaron 37 valores nulos en la columna de valoración de la reseña (*Review Rating*).

---

## 🐍 Análisis Exploratorio de Datos (Python)

El proceso de preparación y limpieza de datos en Python incluyó:

*   **Carga y exploración:** Importación con `pandas`, diagnóstico estructural mediante `df.info()` y análisis estadístico preliminar con `.describe()`.
*   **Tratamiento de nulos:** Imputación de los 37 valores faltantes en *Review Rating* utilizando la calificación mediana por cada categoría de producto.
*   **Estandarización:** Renombrado de variables al formato uniforme `snake_case`.
*   **Ingeniería de características:**
    *   Creación de la variable `Grupo_Edad` para segmentación demográfica.
    *   Cálculo de la métrica `purchase_frequency_days`.
*   **Optimización:** Eliminación de la columna `promo_code_used` por redundancia directa con `discount_applied`.
*   **Migración:** Conexión del script a **MSSQL Server** para la ingesta del DataFrame limpio.

---

## 🗄️ Análisis de Datos con SQL

El script completo con las consultas optimizadas está disponible en la carpeta: [`/sql/consultas.sql`](./sql/consultas.sql). 

A través de consultas estructuradas se resolvieron las siguientes necesidades de negocio:

*   **Ingresos por género:** Comparación del volumen total de compras entre hombres y mujeres.
*   **Consumidores de alto gasto con descuento:** Identificación de clientes que usaron promociones pero superaron el importe de compra promedio.
*   **Top 5 productos mejor valorados:** Extracción de los artículos con el promedio de calificación más alto.
*   **Comparación de envíos:** Análisis del ticket promedio entre las modalidades *Standard* y *Express*.
*   **Suscripciones vs Ingresos:** Evaluación del gasto medio e ingresos totales según el estado de suscripción del cliente.
*   **Dependencia de descuentos:** Identificación del Top 5 de productos que registran la mayor tasa de compras con descuento aplicado.
*   **Segmentación por lealtad:** Clasificación dinámica de la base de clientes en categorías *Nuevos*, *Recurrentes* o *Fieles* con base en su historial de transacciones.
*   **Líderes por categoría:** Listado del Top 3 de productos más vendidos en cada categoría de la tienda mediante funciones de ventana (`ROW_NUMBER`).
*   **Análisis de conversión a suscripción:** Evaluación de la probabilidad y tendencia de suscripción en clientes habituales (con más de 5 compras).

---

## 📈 Panel de Control en Power BI
Desarrollo de un dashboard interactivo en **Power BI** para consolidar de forma visual y dinámica los KPI comerciales descubiertos, permitiendo una navegación ejecutiva de los hallazgos.

---

## 🎯 Recomendaciones Empresariales

*   🚀 **Impulsar las suscripciones:** Diseñar e implementar beneficios exclusivos orientados a la conversión de usuarios recurrentes.
*   🏅 **Fidelización segmentada:** Crear recompensas específicas para mover de forma efectiva a los clientes del segmento *Recurrente* hacia el segmento *Leal*.
*   📉 **Optimización de márgenes:** Evaluar el impacto de la política de descuentos para equilibrar el volumen de ventas sin afectar la rentabilidad.
*   🛍️ **Estrategia de producto:** Destacar prioritariamente en vitrina y campañas digitales los productos mejor valorados y más vendidos por categoría.
*   🎯 **Marketing de precisión:** Concentrar los presupuestos de campaña en los rangos de edad con mayor valor de vida (*LTV*) y usuarios con tracción hacia envíos urgentes.
