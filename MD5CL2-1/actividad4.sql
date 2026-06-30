DROP TABLE IF EXISTS finanzas_personales;

CREATE TABLE finanzas_personales
(
    nombre character varying(20) COLLATE pg_catalog."default" NOT NULL,
    me_debe integer,
    cuotas_cobrar integer,
    le_debo integer,
    cuotas_pagar integer,
    CONSTRAINT finanzas_personales_pkey PRIMARY KEY (nombre)
);

insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('tía carmen', 0, 0, 5000, 1);
insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('papá', 0, 0, 15000, 3);
insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('nacho', 10000, 2, 7000, 1);
insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('almacén esquina', 0, 0, 13000, 2);
insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('vicios varios', 0, 0, 35000, 35);
insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('compañero trabajo', 50000, 5, 0, 0);

select * from finanzas_personales ;

-- R1
SELECT nombre, le_debo
FROM finanzas_personales
WHERE le_debo = (
  SELECT MAX(le_debo)
  FROM finanzas_personales
);

-- R2
SELECT nombre, me_debe
FROM finanzas_personales
WHERE me_debe = (
  SELECT MAX(me_debe)
  FROM finanzas_personales
);

-- R3
SELECT SUM(le_debo) AS total_deuda
FROM finanzas_personales;

-- R4
SELECT AVG(le_debo) AS deuda_promedio
FROM finanzas_personales;

-- R5
SELECT SUM(cuotas_pagar) AS meses_para_saldar_deuda
FROM finanzas_personales
WHERE le_debo > 0;

SELECT CONCAT(
  (SUM(cuotas_pagar)::bigint / 12),
  ' años ',
  (SUM(cuotas_pagar)::bigint % 12),
  ' meses'
) AS tiempo_para_saldar
FROM finanzas_personales
WHERE le_debo > 0
  AND cuotas_pagar > 0;

--R6
--6.1
SELECT
  SUM(le_debo)::bigint AS total_adeudado,
  SUM(me_debe)::bigint AS total_a_favor,
  SUM(le_debo)::bigint - SUM(me_debe)::bigint AS nueva_deuda_reducida
FROM finanzas_personales
WHERE le_debo > 0;

--6.2
SELECT
  SUM(le_debo)::bigint AS total_adeudado,
  SUM(me_debe)::bigint AS total_a_favor,
  SUM(le_debo)::bigint - SUM(me_debe)::bigint AS deuda_reducida,
  SUM(cuotas_pagar)::bigint AS cuotas_totales,
  ROUND(
    (SUM(le_debo)::numeric - SUM(me_debe)::numeric)
    / SUM(cuotas_pagar)::numeric,
    2
  ) AS pago_mensual_restante
FROM finanzas_personales;

-- R7
INSERT INTO finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
VALUES ('pareja', 0, 0, 50000, 1);

SELECT * FROM finanzas_personales;

--R8
SELECT SUM(le_debo::numeric / cuotas_pagar) AS total_neto
FROM finanzas_personales
WHERE cuotas_pagar > 0;

-- R9
UPDATE finanzas_personales
SET cuotas_pagar = 13
WHERE nombre = 'almacén esquina';

SELECT * FROM finanzas_personales;

-- R10
SELECT SUM(le_debo::numeric / cuotas_pagar) AS total_neto
FROM finanzas_personales
WHERE cuotas_pagar > 0;

