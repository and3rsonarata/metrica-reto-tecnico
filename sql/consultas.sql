/* =====================================================================
   Tablas: Depositos, Usuarios (Anexo 2)
   ===================================================================== */

-- ---------------------------------------------------------------------
-- 8. Verificar depósitos consultando directamente la tabla Depositos
--    - Último registro primero
--    - Montos entre 10 y 100
--    - Estado "Exitoso"
--    - Moneda Soles (PEN)
-- ---------------------------------------------------------------------
SELECT
    IdDeposito,
    UsuarioId,
    Monto,
    Moneda,
    Estado,
    FechaCreacion
FROM Depositos
WHERE Monto BETWEEN 10 AND 100
  AND Estado = 'Exitoso'
  AND Moneda = 'PEN'
ORDER BY FechaCreacion DESC, IdDeposito DESC;


-- ---------------------------------------------------------------------
-- 9. Verificar depósitos relacionados con la tabla Usuarios (INNER JOIN)
--    - Usuario Testcalimaco35
--    - Último registro primero
--    - Monto de 100
--    - Estado "Pendiente"
--    - Moneda Soles (PEN)
-- ---------------------------------------------------------------------
SELECT
    d.IdDeposito,
    u.NombreUsuario,
    u.Email,
    d.Monto,
    d.Moneda,
    d.Estado,
    d.FechaCreacion
FROM Depositos AS d
INNER JOIN Usuarios AS u
        ON u.IdUsuario = d.UsuarioId
WHERE u.NombreUsuario = 'Testcalimaco35'
  AND d.Monto = 100
  AND d.Estado = 'Pendiente'
  AND d.Moneda = 'PEN'
ORDER BY d.FechaCreacion DESC, d.IdDeposito DESC;
