Wally Los Gatos, owner of Wally’s Wonderful World of Wall coverings, has hired you as a
consultant to design a database for his chain of three stores that sell wallpaper and accessories.
He would like to track sales, customers, and employees. After an initial meeting with Wally, you
have developed a list of business rules and specifications to begin the design of an E-R model:
• Customers place orders through a branch.
• Wally would like to track the following about customers: Name, Address, City, State, Zip
Code, Telephone, Date of Birth, and Primary Language.
• A customer may place many orders.
• A customer does not always have to order through the same branch all the time.
• Customers may have one or more accounts, although they may also have no accounts.
• The following information needs to be recorded about accounts: Balance, Last payment
date, Last payment amount, and Type.
• A branch may have many customers.
• The following information about each branch needs to be recorded: Branch Number,
Location (Address, City, State, Zip Code), and Square Footage.
• A branch may sell all items or may only sell certain items.
• Orders are composed of one or more items.
• The following information about each order needs to be recorded: Order Date and Credit
Authorization Status.
• Items may be sold by one or more branches.
• We wish to record the following about each item: Description, Color, Size, Pattern, and
Type.
• An item can be composed of multiple items; for example, a dining room wall covering set
(item 20) may consist of wallpaper (item 22) and borders (item 23).
• Wally employs 56 employees.
• He would like to track the following information about employees: Name, Address
(Street, City, State, Zip Code), Telephone, Date of Hire, Title, Salary, Skill, and Age.
• Each employee works in one and only one branch.
• Each employee may have one or more dependents. We wish to record the name of the
dependent as well as the age and relationship.
• Employees can have one or more skills.
Based upon this information, draw an E-R. Please indicate any assumptions that you have
made.


Entities & Attribute
Entity	Attributes	Notes
Customer	ID (PK), Name, Address (Street, City, State, Zip), Phone, DOB, Primary Language	
Account	Account Number (PK), Balance, Last Payment Date, Last Payment Amount, Type	Linked to Customer.
Order	Order Number (PK), Order Date, Credit Auth Status	Links Customer to Branch.
Branch	Branch Number (PK), Address (Street, City, State, Zip), Square Footage	
Item	Item ID (PK), Description, Color, Size, Pattern, Type	Includes recursive relationship.
Employee	Employee ID (PK), Name, Address, Phone, Date of Hire, Title, Salary, Age	
Dependent	Dependent Name, Age, Relationship	Weak entity (tied to Employee).

Relationships
Customer & Order: One-to-Many (1:M). A customer can place many orders; an order belongs to one customer.

    Customer & Account: One-to-Many (1:M). A customer can have zero, one, or multiple accounts.

    Branch & Order: One-to-Many (1:M). Each order is placed through one specific branch.

    Order & Item: Many-to-Many (M:N). An order can have many items, and an item can appear on many orders. This requires a "Line Item" or "Order Detail" bridge table.

    Branch & Item: Many-to-Many (M:N). A branch carries many items, and an item can be sold at multiple branches.

    Item & Item (Self-Join): A "Recursive" relationship where one item (a set) can be composed of multiple other items.

    Employee & Branch: Many-to-One (M:1). Many employees work at one branch; each employee is assigned to exactly one branch.

    Employee & Dependent: One-to-Many (1:M). An employee can have multiple dependents.

    Employee & Skill: One-to-Many (1:M). Since Wally wants to track "Skill" as a plural attribute, this is modeled as a multi-valued attribute or a separate table.


Assumptions
To ensure the database functions logically, I have made the following assumptions:

    Unique Identifiers: While not explicitly mentioned, I have assumed "Primary Keys" (like Customer ID or Employee ID) exist to uniquely identify records.

    Item Composition: For the "sets" (e.g., dining room wall covering), I assume that a "Component" table will link an Item ID to its constituent Item IDs.

    Address Normalization: Addresses are treated as composite attributes (Street, City, State, Zip) to allow for better reporting by region.

    Skills: Since an employee can have multiple skills, "Skill" is treated as a separate table linked to the Employee to avoid data redundancy.

    Accounts: Since a customer can have no accounts, the relationship is optional on the Account side.
