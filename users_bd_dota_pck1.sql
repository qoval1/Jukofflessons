CREATE OR REPLACE package "C##DROWKA".pck_changes IS
-- пакет на администрирование(управление) таблицей
PROCEDURE pr_add_user 
(
  pv_nickname IN varchar2
  ,pn_password IN NUMBER
  ,pv_email IN varchar2
  ,pn_phone IN NUMBER
  ,pv_activeflg IN varchar2
);
  PROCEDURE pr_del_user(pv_nickname IN varchar2);
  
  PROCEDURE pr_update_user_password(pv_nickname IN varchar2, pn_password IN number);
  
  PROCEDURE pr_change_flg_user(pv_nickname IN varchar2, pv_flag IN varchar2);
  
  FUNCTION fn_is_user_exists(fv_nickname IN varchar2, fb_need_put_line in boolean default true) RETURN boolean;
END pck_changes;
------------------------------------------------------------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY "C##DROWKA".pck_changes IS
------------------------------------------------------------------------------------------------------------------------------------
-- Процедура на создание пользователя
PROCEDURE pr_add_user (
   pv_nickname IN varchar2
  ,pn_password IN NUMBER
  ,pv_email IN varchar2
  ,pn_phone IN NUMBER
  ,pv_activeflg IN varchar2
  )
  IS ln_count_name NUMBER;
     ln_count_phone NUMBER;
     ln_count_email NUMBER;
BEGIN
  SELECT count(pv_nickname)
    INTO ln_count_name
    FROM users_bd_dota
   WHERE upper(pv_nickname) = upper(pr_add_user.pv_nickname);

  SELECT count(pn_phone)
    INTO ln_count_phone
    FROM users_bd_dota
   WHERE pn_phone = pr_add_user.pn_phone;

  SELECT count(pv_email)
    INTO ln_count_email
    FROM users_bd_dota
   WHERE pv_email = pr_add_user.pv_email;
  IF (ln_count_name = 0) AND (ln_count_phone = 0) AND (ln_count_email = 0) then
    INSERT INTO users_bd_dota (nickname, password, email, phone, activeflg, reg_date, change_date)
    VALUES (upper(pr_add_user.pv_nickname), pr_add_user.pn_password, pr_add_user.pv_email, pr_add_user.pn_phone, pr_add_user.pv_activeflg, sysdate, sysdate);
    dbms_output.put_line('Пользователь с именем ' || pr_add_user.pv_nickname || ' добавлен');
  ELSE
    IF ln_count_name = 1 THEN
      dbms_output.put_line('Пользователь с таким именем уже существует');
    END IF;
    IF ln_count_phone = 1 then
      dbms_output.put_line('Пользователь с таким телефоном уже существует');
    END IF;
    IF ln_count_email = 1 THEN
      dbms_output.put_line('Пользователь с таким email уже существует');
    END IF;
  END IF;
END;
---------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------
-- процедура на удаление 
PROCEDURE pr_del_user (pv_nickname IN varchar2)
IS
BEGIN
  IF fn_is_user_exists(pv_nickname) THEN
    DELETE FROM users_bd_dota WHERE nickname = pr_del_user.pv_nickname;
    dbms_output.put_line('Пользователь ' || pr_del_user.pv_nickname || ' удален');
  END IF;
END;
----------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------------------
-- процедура на изменение пароля
PROCEDURE pr_update_user_password(pv_nickname IN varchar2, pn_password IN NUMBER)
IS
BEGIN
  IF fn_is_user_exists(pv_nickname) then
    UPDATE users_bd_dota SET password = pr_update_user_password.pn_password, change_date = sysdate WHERE nickname = pr_update_user_password.pv_nickname;
    dbms_output.put_line('Пароль обновлен');
  END IF;
END;
----------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------------------
-- Процедура на изменение флага
PROCEDURE pr_change_flg_user (pv_nickname IN varchar2, pv_flag IN varchar2)
IS
BEGIN
  IF fn_is_user_exists(pv_nickname) THEN
    UPDATE users_bd_dota SET activeflg = pr_change_flg_user.pv_flag, change_date = sysdate WHERE nickname = pr_change_flg_user.pv_nickname;
    dbms_output.put_line('Статус изменен');
  END IF;
END;
----------------------------------------------------------------------------------------------------------------------------------------
-- функция на проверку существования пользователя
FUNCTION fn_is_user_exists(fv_nickname IN varchar2, fb_need_put_line IN boolean DEFAULT true ) RETURN boolean
AS
   ln_count_name NUMBER;
BEGIN
  SELECT count(nickname) INTO ln_count_name FROM users_bd_dota WHERE nickname = fn_is_user_exists.fv_nickname;
  IF ln_count_name = 0 AND fb_need_put_line THEN
    dbms_output.put_line('Пользователя не существует');
  END IF;
  RETURN ln_count_name > 0;
END;

END;
----------------------------------------------------------------------------------------------------------------------------------------

