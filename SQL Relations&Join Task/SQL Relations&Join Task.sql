CREATE TABLE Categories (
    ID INT PRIMARY KEY,
    [Name] VARCHAR(50)
);

CREATE TABLE Meals (
    ID INT PRIMARY KEY,
    [Name] VARCHAR(50),
    Category_id INT,
    FOREIGN KEY (Category_id) REFERENCES Categories(ID)
);

INSERT INTO Categories (ID, Name) VALUES
(1, 'Soups'),
(2, 'Grill'),
(3, 'Desserts'),
(4, 'Drinks')

INSERT INTO Meals (ID, Name, Category_id) VALUES
(1, 'Chicken Soup', 1),
(2, 'Lentil Soup', 1),
(3, 'Kebab', 2),
(4, 'Brownie', 3),
(5, 'Mystery Meal', NULL),
(6, 'Chef Special', NULL)

SELECT * FROM Meals 
JOIN Categories
ON Category_id=Categories.ID

SELECT * FROM Meals 
LEFT JOIN Categories
ON Category_id=Categories.ID

SELECT * FROM Categories 
LEFT JOIN Meals
ON Categories.ID=Meals.Category_id

SELECT * FROM Meals
WHERE Category_id IS NULL

SELECT * FROM Categories 
LEFT JOIN Meals
ON Categories.ID=Meals.Category_id
WHERE Meals.ID IS NULL

SELECT * FROM Meals 
FULL OUTER JOIN Categories
ON Category_id=Categories.ID





