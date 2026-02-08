-- 1. Branches
CREATE TABLE Branch (
    BranchNumber INT PRIMARY KEY,
    Street VARCHAR(255),
    City VARCHAR(100),
    State CHAR(2),
    ZipCode VARCHAR(10),
    SquareFootage INT
);

-- 2. Customers
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Street VARCHAR(255),
    City VARCHAR(100),
    State CHAR(2),
    ZipCode VARCHAR(10),
    Telephone VARCHAR(15),
    DOB DATE,
    PrimaryLanguage VARCHAR(50)
);

-- 3. Accounts (Linked to Customer)
CREATE TABLE Account (
    AccountNumber INT PRIMARY KEY,
    CustomerID INT,
    Balance DECIMAL(10, 2),
    LastPaymentDate DATE,
    LastPaymentAmount DECIMAL(10, 2),
    AccountType VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- 4. Employees
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    BranchNumber INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Street VARCHAR(255),
    City VARCHAR(100),
    State CHAR(2),
    ZipCode VARCHAR(10),
    Telephone VARCHAR(15),
    HireDate DATE,
    Title VARCHAR(50),
    Salary DECIMAL(12, 2),
    Age INT,
    FOREIGN KEY (BranchNumber) REFERENCES Branch(BranchNumber)
);

-- 5. Employee Skills (Handling one-to-many skills)
CREATE TABLE EmployeeSkill (
    EmployeeID INT,
    Skill VARCHAR(100),
    PRIMARY KEY (EmployeeID, Skill),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- 6. Dependents (Weak entity)
CREATE TABLE Dependent (
    EmployeeID INT,
    DependentName VARCHAR(100),
    Age INT,
    Relationship VARCHAR(50),
    PRIMARY KEY (EmployeeID, DependentName),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- 7. Items
CREATE TABLE Item (
    ItemID INT PRIMARY KEY,
    Description TEXT,
    Color VARCHAR(30),
    Size VARCHAR(30),
    Pattern VARCHAR(50),
    ItemType VARCHAR(50)
);

-- 8. Item Composition (Self-Join for Item Sets)
CREATE TABLE ItemComposition (
    ParentItemID INT,
    ComponentItemID INT,
    PRIMARY KEY (ParentItemID, ComponentItemID),
    FOREIGN KEY (ParentItemID) REFERENCES Item(ItemID),
    FOREIGN KEY (ComponentItemID) REFERENCES Item(ItemID)
);

-- 9. Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    BranchNumber INT,
    OrderDate DATE,
    CreditAuthStatus VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (BranchNumber) REFERENCES Branch(BranchNumber)
);

-- 10. Order Items (Bridge table for M:N Order-to-Item)
CREATE TABLE OrderItem (
    OrderID INT,
    ItemID INT,
    Quantity INT DEFAULT 1,
    PRIMARY KEY (OrderID, ItemID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
);

-- 11. Branch Inventory (Bridge table for M:N Branch-to-Item)
CREATE TABLE BranchInventory (
    BranchNumber INT,
    ItemID INT,
    PRIMARY KEY (BranchNumber, ItemID),
    FOREIGN KEY (BranchNumber) REFERENCES Branch(BranchNumber),
    FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
);
