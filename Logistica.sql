CREATE DATABASE analisis_logistica;
USE analisis_logistica;

USE analisis_logistica;

CREATE TABLE logistica_raw (
    `Type` VARCHAR(50),
    `Days for shipping (real)` INT,
    `Days for shipment (scheduled)` INT,
    `Benefit per order` DECIMAL(15,2),
    `Sales per customer` DECIMAL(15,2),
    `Delivery Status` VARCHAR(100),
    `Late_delivery_risk` TINYINT,
    `Category Id` INT,
    `Category Name` VARCHAR(150),
    `Customer City` VARCHAR(150),
    `Customer Country` VARCHAR(100),
    `Customer Id` INT,
    `Customer Segment` VARCHAR(100),
    `Customer State` VARCHAR(100),
    `Department Id` INT,
    `Department Name` VARCHAR(150),
    `Latitude` DECIMAL(12,8),
    `Longitude` DECIMAL(12,8),
    `Market` VARCHAR(100),
    `Order City` VARCHAR(150),
    `Order Country` VARCHAR(100),
    `Order Customer Id` INT,
    `order date (DateOrders)` DATETIME,
    `Order Id` INT,
    `Order Item Cardprod Id` INT,
    `Order Item Discount` DECIMAL(15,2),
    `Order Item Discount Rate` DECIMAL(10,4),
    `Order Item Id` INT,
    `Order Item Product Price` DECIMAL(15,2),
    `Order Item Profit Ratio` DECIMAL(10,6),
    `Order Item Quantity` INT,
    `Sales` DECIMAL(15,2),
    `Order Item Total` DECIMAL(15,2),
    `Order Profit Per Order` DECIMAL(15,2),
    `Order Region` VARCHAR(150),
    `Order State` VARCHAR(150),
    `Order Status` VARCHAR(100),
    `Product Card Id` INT,
    `Product Category Id` INT,
    `Product Description` TEXT,
    `Product Image` VARCHAR(500),
    `Product Name` VARCHAR(255),
    `Product Price` DECIMAL(15,2),
    `Product Status` TINYINT,
    `shipping date (DateOrders)` DATETIME,
    `Shipping Mode` VARCHAR(100),
    `order_date_limpia` DATETIME
);
SHOW TABLES;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT DATABASE();
SELECT COUNT(*) FROM logistica_raw;

USE analisis_logistica;

SELECT COUNT(*) 
FROM logistica_raw;

USE analisis_logistica;

SHOW TABLES;
SELECT DATABASE();

CREATE DATABASE IF NOT EXISTS analisis_logistica;

USE analisis_logistica;

SELECT DATABASE();

SELECT DATABASE();

SHOW TABLES;

SELECT COUNT(*) 
FROM logistica_raw;

DESCRIBE logistica_raw;

ALTER TABLE logistica_raw
MODIFY `Benefit per order` DECIMAL(18,8),
MODIFY `Sales per customer` DECIMAL(18,8),
MODIFY `Latitude` DECIMAL(12,8),
MODIFY `Longitude` DECIMAL(12,8),
MODIFY `Order Item Discount` DECIMAL(18,8),
MODIFY `Order Item Discount Rate` DECIMAL(12,9),
MODIFY `Order Item Product Price` DECIMAL(18,8),
MODIFY `Order Item Profit Ratio` DECIMAL(12,9),
MODIFY `Sales` DECIMAL(18,8),
MODIFY `Order Item Total` DECIMAL(18,8),
MODIFY `Order Profit Per Order` DECIMAL(18,8),
MODIFY `Product Price` DECIMAL(18,8);

DESCRIBE logistica_raw;
SHOW VARIABLES LIKE 'secure_file_priv';
SHOW VARIABLES LIKE 'local_infile';

SELECT COUNT(*) AS total_registros
FROM logistica_raw;


USE analisis_logistica;

LOAD DATA LOCAL INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/logistica_final_corregido.csv'
INTO TABLE logistica_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `Type`,
    `Days for shipping (real)`,
    `Days for shipment (scheduled)`,
    `Benefit per order`,
    `Sales per customer`,
    `Delivery Status`,
    `Late_delivery_risk`,
    `Category Id`,
    `Category Name`,
    `Customer City`,
    `Customer Country`,
    `Customer Id`,
    `Customer Segment`,
    `Customer State`,
    `Department Id`,
    `Department Name`,
    `Latitude`,
    `Longitude`,
    `Market`,
    `Order City`,
    `Order Country`,
    `Order Customer Id`,
    @order_date,
    `Order Id`,
    `Order Item Cardprod Id`,
    `Order Item Discount`,
    `Order Item Discount Rate`,
    `Order Item Id`,
    `Order Item Product Price`,
    `Order Item Profit Ratio`,
    `Order Item Quantity`,
    `Sales`,
    `Order Item Total`,
    `Order Profit Per Order`,
    `Order Region`,
    `Order State`,
    `Order Status`,
    `Product Card Id`,
    `Product Category Id`,
    `Product Description`,
    `Product Image`,
    `Product Name`,
    `Product Price`,
    `Product Status`,
    @shipping_date,
    `Shipping Mode`,
    @order_date_limpia
)
SET
    `order date (DateOrders)` = STR_TO_DATE(@order_date, '%d-%m-%Y %H:%i'),
    `shipping date (DateOrders)` = STR_TO_DATE(@shipping_date, '%d-%m-%Y %H:%i'),
    `order_date_limpia` = STR_TO_DATE(@order_date_limpia, '%d-%m-%Y %H:%i');
    
    SELECT COUNT(*) AS total_registros
FROM logistica_raw;


SELECT
    `Benefit per order`,
    `Sales per customer`,
    `Order Item Discount`,
    `Order Item Discount Rate`,
    `Order Item Product Price`,
    `Order Item Profit Ratio`,
    `Order Item Total`,
    `Order Profit Per Order`
FROM logistica_raw
LIMIT 10;
SHOW WARNINGS LIMIT 10;
SELECT
    COUNT(*) AS total,
    SUM(`Order Item Discount` IS NULL) AS descuentos_nulos,
    SUM(`Benefit per order` IS NULL) AS beneficios_nulos,
    SUM(`Sales per customer` IS NULL) AS ventas_nulas,
    SUM(`Order Item Total` IS NULL) AS totales_nulos,
    SUM(`Order Profit Per Order` IS NULL) AS ganancias_nulas
FROM logistica_raw;
SELECT COUNT(*) AS ids_unicos
FROM (
    SELECT DISTINCT `Order Item Id`
    FROM logistica_raw
) AS identificadores;
SELECT
    SUM(`Type` IS NULL) AS tipo_nulos,
    SUM(`Delivery Status` IS NULL) AS estado_entrega_nulos,
    SUM(`Category Name` IS NULL) AS categoria_nulos,
    SUM(`Customer Id` IS NULL) AS cliente_nulos,
    SUM(`Order Id` IS NULL) AS pedido_nulos,
    SUM(`Order Status` IS NULL) AS estado_pedido_nulos,
    SUM(`Product Name` IS NULL) AS producto_nulos,
    SUM(`Shipping Mode` IS NULL) AS envio_nulos
FROM logistica_raw;
SELECT
    COUNT(*) AS total,
    SUM(`order date (DateOrders)` IS NULL) AS fechas_pedido_nulas,
    SUM(`shipping date (DateOrders)` IS NULL) AS fechas_envio_nulas,
    SUM(`order_date_limpia` IS NULL) AS fechas_limpias_nulas,
    MIN(`order date (DateOrders)`) AS fecha_minima,
    MAX(`order date (DateOrders)`) AS fecha_maxima
FROM logistica_raw;
SELECT
    MIN(Sales) AS venta_minima,
    MAX(Sales) AS venta_maxima,
    MIN(`Order Item Discount`) AS descuento_minimo,
    MAX(`Order Item Discount`) AS descuento_maximo,
    MIN(`Order Item Quantity`) AS cantidad_minima,
    MAX(`Order Item Quantity`) AS cantidad_maxima,
    MIN(`Order Item Profit Ratio`) AS margen_minimo,
    MAX(`Order Item Profit Ratio`) AS margen_maximo
FROM logistica_raw;
SELECT
    COUNT(*) AS descuentos_mayores_precio
FROM logistica_raw
WHERE `Order Item Discount` > `Order Item Product Price`;
SELECT
    `Order Item Id`,
    `Order Item Product Price`,
    `Order Item Discount`,
    `Order Item Discount Rate`,
    `Order Item Total`,
    Sales
FROM logistica_raw
WHERE `Order Item Discount` > `Order Item Product Price`
LIMIT 10;
SELECT
    COUNT(*) AS registros,
    SUM(
        ABS(`Order Item Discount` -
        (Sales * `Order Item Discount Rate`)) > 0.01
    ) AS diferencias_descuento
FROM logistica_raw;
SELECT
    `Order Item Id`,
    Sales,
    `Order Item Discount Rate`,
    `Order Item Discount`,
    ROUND(Sales * `Order Item Discount Rate`, 2) AS descuento_calculado,
    `Order Item Total`
FROM logistica_raw
WHERE ABS(
    `Order Item Discount` -
    (Sales * `Order Item Discount Rate`)
) > 0.01
LIMIT 10;
SELECT
    COUNT(*) AS total_registros,
    SUM(
        ABS(Sales - `Order Item Discount` - `Order Item Total`) > 0.01
    ) AS diferencias_entre_venta_descuento_total
FROM logistica_raw;
SELECT
    `Order Item Id`,
    Sales,
    `Order Item Discount`,
    `Order Item Total`,
    ROUND(Sales - `Order Item Discount`, 2) AS total_calculado,
    `Order Item Quantity`,
    `Order Item Product Price`
FROM logistica_raw
WHERE ABS(
    Sales - `Order Item Discount` - `Order Item Total`
) > 0.01
LIMIT 10;
SELECT
    MAX(ABS(
        Sales - `Order Item Discount` - `Order Item Total`
    )) AS diferencia_maxima,
    AVG(ABS(
        Sales - `Order Item Discount` - `Order Item Total`
    )) AS diferencia_promedio
FROM logistica_raw;
SELECT
    COUNT(*) AS total_registros,
    SUM(`Order Item Profit Ratio` < 0) AS margenes_negativos,
    SUM(`Order Item Profit Ratio` = 0) AS margenes_cero,
    SUM(`Order Item Profit Ratio` > 0) AS margenes_positivos
FROM logistica_raw;
SELECT
    COUNT(*) AS margenes_negativos,
    MIN(`Order Item Profit Ratio`) AS margen_minimo,
    MAX(`Order Item Profit Ratio`) AS margen_negativo_maximo,
    SUM(`Order Item Profit Ratio` < -1) AS margenes_menores_a_menos_uno
FROM logistica_raw
WHERE `Order Item Profit Ratio` < 0;
SELECT
    `Order Item Id`,
    Sales,
    `Order Item Profit Ratio`,
    `Benefit per order`,
    `Order Item Product Price`,
    `Order Item Quantity`
FROM logistica_raw
WHERE `Order Item Profit Ratio` < -1
LIMIT 10;
SELECT
    COUNT(*) AS total,
    SUM(
        ABS(
            `Order Item Profit Ratio` -
            (`Benefit per order` / Sales)
        ) > 0.01
    ) AS diferencias_margen_beneficio
FROM logistica_raw
WHERE Sales <> 0;
SELECT
    `Order Item Id`,
    Sales,
    `Benefit per order`,
    `Order Item Profit Ratio`,
    ROUND(`Benefit per order` / Sales, 4) AS margen_calculado
FROM logistica_raw
WHERE ABS(
    `Order Item Profit Ratio` -
    (`Benefit per order` / Sales)
) > 0.01
LIMIT 10;
SELECT
    SUM(`Order Item Quantity` <= 0) AS cantidades_no_validas,
    SUM(`Order Item Product Price` <= 0) AS precios_no_validos,
    SUM(Sales <= 0) AS ventas_no_validas,
    SUM(`Product Price` <= 0) AS precios_catalogo_no_validos
FROM logistica_raw;
SELECT
    `Order Status`,
    COUNT(*) AS cantidad
FROM logistica_raw
GROUP BY `Order Status`
ORDER BY cantidad DESC;
SELECT
    `Shipping Mode`,
    COUNT(*) AS cantidad
FROM logistica_raw
GROUP BY `Shipping Mode`
ORDER BY cantidad DESC;
SELECT
    COUNT(DISTINCT `Category Name`) AS categorias,
    COUNT(DISTINCT `Department Name`) AS departamentos
FROM logistica_raw;
SELECT
    `Order Id`,
    `Order Item Id`,
    COUNT(*) AS repeticiones
FROM logistica_raw
GROUP BY `Order Id`, `Order Item Id`
HAVING COUNT(*) > 1
LIMIT 10;
CREATE TABLE logistica_limpia AS
SELECT *
FROM logistica_raw;
SELECT
    (SELECT COUNT(*) FROM logistica_raw) AS registros_raw,
    (SELECT COUNT(*) FROM logistica_limpia) AS registros_limpios;
SELECT
    SUM(`Order Id` IS NULL) AS pedidos_nulos,
    SUM(`Order Item Id` IS NULL) AS articulos_nulos,
    SUM(Sales IS NULL) AS ventas_nulas,
    SUM(`Order Status` IS NULL) AS estados_nulos,
    SUM(`Shipping Mode` IS NULL) AS envios_nulos
FROM logistica_limpia;
SELECT
    COUNT(*) AS margenes_extremos
FROM logistica_limpia
WHERE `Order Item Profit Ratio` < -1;
SELECT
    COUNT(*) AS total_registros,
    SUM(Sales) AS ventas_totales,
    SUM(`Order Item Total`) AS total_despues_descuentos,
    SUM(`Benefit per order`) AS beneficio_total,
    AVG(`Order Item Profit Ratio`) AS margen_promedio,
    SUM(`Order Item Quantity`) AS unidades_vendidas
FROM logistica_limpia;
SELECT
    Market,
    COUNT(*) AS cantidad_registros,
    SUM(Sales) AS ventas_totales,
    SUM(`Benefit per order`) AS beneficio_total
FROM logistica_limpia
GROUP BY Market
ORDER BY ventas_totales DESC;
SELECT
    `Order Region`,
    COUNT(*) AS cantidad_registros,
    SUM(Sales) AS ventas_totales,
    SUM(`Benefit per order`) AS beneficio_total
FROM logistica_limpia
GROUP BY `Order Region`
ORDER BY ventas_totales DESC;
SELECT
    `Category Name`,
    COUNT(*) AS cantidad_registros,
    SUM(Sales) AS ventas_totales,
    SUM(`Benefit per order`) AS beneficio_total
FROM logistica_limpia
GROUP BY `Category Name`
ORDER BY ventas_totales DESC;
SELECT
    `Department Name`,
    COUNT(*) AS cantidad_registros,
    SUM(Sales) AS ventas_totales,
    SUM(`Benefit per order`) AS beneficio_total
FROM logistica_limpia
GROUP BY `Department Name`
ORDER BY ventas_totales DESC;
SELECT
    `Delivery Status`,
    COUNT(*) AS cantidad_registros,
    AVG(`Days for shipping (real)`) AS promedio_dias_reales,
    AVG(`Days for shipment (scheduled)`) AS promedio_dias_programados
FROM logistica_limpia
GROUP BY `Delivery Status`
ORDER BY cantidad_registros DESC;
SELECT
    Late_delivery_risk,
    COUNT(*) AS cantidad_registros,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM logistica_limpia), 2) AS porcentaje
FROM logistica_limpia
GROUP BY Late_delivery_risk
ORDER BY Late_delivery_risk;
SELECT
    `Shipping Mode`,
    COUNT(*) AS cantidad_registros,
    AVG(`Days for shipping (real)`) AS promedio_dias_reales,
    SUM(CASE WHEN Late_delivery_risk = 1 THEN 1 ELSE 0 END) AS registros_con_riesgo
FROM logistica_limpia
GROUP BY `Shipping Mode`
ORDER BY cantidad_registros DESC;
SELECT
    `Shipping Mode`,
    COUNT(*) AS total_registros,
    SUM(CASE WHEN Late_delivery_risk = 1 THEN 1 ELSE 0 END) AS registros_con_riesgo,
    ROUND(
        SUM(CASE WHEN Late_delivery_risk = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS porcentaje_riesgo
FROM logistica_limpia
GROUP BY `Shipping Mode`
ORDER BY porcentaje_riesgo DESC;
SELECT COUNT(*) AS total_registros
FROM logistica_limpia;
SELECT COUNT(*) AS total_columnas
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'analisis_logistica'
AND TABLE_NAME = 'logistica_limpia';
SELECT
    ORDINAL_POSITION,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'analisis_logistica'
AND TABLE_NAME = 'logistica_limpia'
ORDER BY ORDINAL_POSITION;
SELECT * FROM logistica_limpia;
SELECT
    SUM(Sales IS NULL) AS ventas_nulas,
    SUM(`Benefit per order` IS NULL) AS beneficios_nulos,
    SUM(`Order Item Quantity` IS NULL) AS cantidades_nulas,
    SUM(`Order Status` IS NULL) AS estados_nulos,
    SUM(`Shipping Mode` IS NULL) AS modalidades_nulas,
    SUM(`Delivery Status` IS NULL) AS entregas_nulas
FROM logistica_limpia;
SELECT *
FROM logistica_limpia;
SELECT *
FROM logistica_limpia;

