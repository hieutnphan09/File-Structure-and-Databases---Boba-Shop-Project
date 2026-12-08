USE BOBA_SHOP;

-- Query 1: Retrieve orders for Classic Milk Tea, with customer name and employee details (i.e. name and typeof employee, Full Time or Part Time).
SELECT OT.item_ID, OT.menu_item_ID, MI.name,
       C.name, E.Fname, E.Lname, E.employee_type
FROM ORDER_ITEM AS OT, MENU_ITEM AS MI,
     CUSTOMER AS C, EMPLOYEE AS E
WHERE OT.menu_item_ID = 'MT0001'
    AND OT.menu_item_ID = MI.ID_number
    AND OT.customer_ID = C.ID
    AND OT.employee_ID = E.employee_ID;

-- Query 2: Retrieve employee's information who is responsible to keep track on the quantity of Strawberry Syrup and Tapioca Pearls.
SELECT S.employee_ID, E.Fname, E.Lname,
       S.inventory_item_ID, II.name, II.quantity, II.supplier
FROM STOCKS AS S, EMPLOYEE AS E, INVENTORY_ITEM AS II
WHERE S.inventory_item_ID IN ('ING00011', 'INGTP001')
    AND S.employee_ID = E.employee_ID
    AND S.inventory_item_ID = II.ingredient_ID;
