-- Package Specification
CREATE OR REPLACE PACKAGE bank_package AS
    PROCEDURE add_customer(
        p_customer_id NUMBER,
        p_name        VARCHAR2,
        p_balance     NUMBER
    );

    FUNCTION get_balance(
        p_customer_id NUMBER
    ) RETURN NUMBER;
END bank_package;
/

-- Package Body
CREATE OR REPLACE PACKAGE BODY bank_package AS

    PROCEDURE add_customer(
        p_customer_id NUMBER,
        p_name        VARCHAR2,
        p_balance     NUMBER
    ) IS
    BEGIN
        INSERT INTO customers(customer_id, customer_name, balance)
        VALUES (p_customer_id, p_name, p_balance);

        COMMIT;
    END add_customer;

    FUNCTION get_balance(
        p_customer_id NUMBER
    ) RETURN NUMBER IS
        v_balance NUMBER;
    BEGIN
        SELECT balance
        INTO v_balance
        FROM customers
        WHERE customer_id = p_customer_id;

        RETURN v_balance;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 0;
    END get_balance;

END bank_package;
/
