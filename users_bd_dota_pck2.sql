-- Пакет на восстановление данных из таблицы
CREATE OR REPLACE package "C##DROWKA".pck_security IS


PROCEDURE pr_current_log_or_pass (pv_nickname IN varchar2, pn_password IN NUMBER);

FUNCTION fn_restore_pass_from_email (fv_email IN varchar2) RETURN NUMBER;

FUNCTION fn_restore_pass_from_phone (fn_phone IN number) RETURN NUMBER;

END pck_security;

CREATE OR REPLACE PACKAGE BODY "C##DROWKA".pck_security IS
------------------------------------------------------------------------------------------------------------------------------------
-- Процедура проверки данных
PROCEDURE pr_current_log_or_pass (pv_nickname IN varchar2, pn_password IN NUMBER)
IS ln_count_pass NUMBER;
BEGIN
  SELECT count(password) INTO ln_count_pass FROM users_bd_dota WHERE password = pr_current_log_or_pass.pn_password AND nickname = pr_current_log_or_pass.pv_nickname;
  IF ln_count_pass > 0 THEN
    dbms_output.put_line('Данные введены корректно');
  ELSE
    dbms_output.put_line('Пароль или логин введены некорректно');
  END IF;
END pr_current_log_or_pass;
------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------
-- функция на восстановление пароля по email
FUNCTION fn_restore_pass_from_email (fv_email IN varchar2) RETURN NUMBER
is  ln_restore_pass number;
    ln_count_email NUMBER;
BEGIN
  SELECT count(email) INTO ln_count_email FROM users_bd_dota WHERE email = fn_restore_pass_from_email.fv_email;
  IF ln_count_email > 0 THEN
    SELECT password INTO ln_restore_pass FROM users_bd_dota WHERE email = fn_restore_pass_from_email.fv_email;
    dbms_output.put_line('Ваш пароль ' || ln_restore_pass);
   ELSE
    dbms_output.put_line ('Такого email не существует');
  END IF;
  RETURN ln_restore_pass;
END fn_restore_pass_from_email;
------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------
-- функция на восстановление пароля по телефону
FUNCTION fn_restore_pass_from_phone (fn_phone IN number) RETURN NUMBER
IS ln_restore_pass NUMBER;
   ln_count_phone NUMBER;
BEGIN
  SELECT count(phone) INTO ln_count_phone FROM users_bd_dota WHERE phone = fn_restore_pass_from_phone.fn_phone;
  IF ln_count_phone > 0 THEN
    SELECT password INTO ln_restore_pass FROM users_bd_dota WHERE phone = fn_restore_pass_from_phone.fn_phone;
    dbms_output.put_line('Ваш пароль ' || ln_restore_pass);
  ELSE
    dbms_output.put_line('Такого телефона не существует');
  END IF;
  RETURN ln_restore_pass;
END fn_restore_pass_from_phone;
------------------------------------------------------------------------------------------------------------------------------------
END pck_security;