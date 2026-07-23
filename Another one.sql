/*Tables*/

/*clients Table*/
CREATE TABLE clients
(ClientID int identity(1,1) PRIMARY KEY,
Fname varchar(15) NOT NULL,
Lname varchar(15) NOT NULL,
Phone varchar(16),
Email varchar(45),
StAddress varchar(100))

/*account table*/
CREATE TABLE account
(AccountID int identity(1,1) PRIMARY KEY,
AccName varchar(20) NOT NULL,
LastModifiedDate date,
ClientID int FOREIGN KEY references clients(clientID))

/*services table*/
/*will be a drop down box in my windows form app*/
CREATE TABLE Iservice
(ServiceID int identity(1,1) PRIMARY KEY,
ServName varchar(20) NOT NULL,
ServDesc varchar(100))

/*Subscriptions table*/
CREATE TABLE subscriptions
(SubscriptionID int identity(1,1) PRIMARY KEY,
SubsDate date,
AccountID int FOREIGN KEY references account(accountID),
ServiceID int FOREIGN KEY references Iservice(serviceID))

/*billing table*/
CREATE TABLE billing
(BillingID int identity(1,1) PRIMARY KEY,
BillDate date,
Ammount decimal(10,2),
PaymentStatus varchar(10),
SubscriptionID int FOREIGN KEY references subscriptions(SubscriptionID))

/*cybersecurity Incident table*/
CREATE TABLE cybersecurityincident
(IncidentID int identity(1,1) PRIMARY KEY,
IncType varchar(20),
IncDesc varchar(100),
incDate date,
ResolutionStatus varchar(10),
AccountID int FOREIGN KEY references account(AccountID))

/*Dropping Tables*/
DROP TABLE clients
DROP TABLE account
DROP TABLE Iservice
DROP TABLE subscriptions
DROP TABLE billing
DROP TABLE cybersecurityincident

/*regarding the inserting of data, all of these insert into are in order and will need to be inserted one by one
in order to prevent errors, especailly the services data*/

/*Services*/
INSERT INTO Iservice VALUES ('CLOSTOR','Secure Cloud Storage')
INSERT INTO Iservice VALUES ('VIRTMAC','Virtual Machines')
INSERT INTO Iservice VALUES ('CYBEMON','Cybersecurity Monitoring')

/*TV's Frank Data*/
INSERT INTO clients VALUES ('TVs','Frank','555-1234-123','TVsFrank@Deep13.com','Deep13, Gizmoinc Institute, Minnesota, USA, Earth')
INSERT INTO account VALUES ('FrankMainAccount', '2024-01-15',1)
INSERT INTO subscriptions VALUES ('2024-01-15',1,1)
INSERT INTO billing VALUES ('2024-09-12',100.00,'Paid',1)
INSERT INTO cybersecurityincident VALUES ('DDOS Attack','Mitigated DDos Attack','2024-02-20','Resolved',1)

/*Dr Clayton Forester's Data*/
INSERT INTO clients VALUES ('Dr. Clayton','Forester','555-1234-124','DrClaytonForester@Deep13','Deep13, Gizmoinc Institute, Minnesota, USA Earth')
INSERT INTO account VALUES ('Dr.FsMainAccount','2022-08-15',2)
INSERT INTO subscriptions VALUES ('2023-01-15',2,3)
INSERT INTO billing VALUES ('2024-09-12',150.00,'Unpaid',2)
INSERT INTO cybersecurityincident VALUES ('DDOS Attack','Mitigated DDOS Attack','2024-02-20','Resolved',2)

/*TV's Frank's Extra Account*/
INSERT INTO account VALUES ('FranksSecAcc', '2024-01-25',1)
INSERT INTO subscriptions VALUES ('2024-02-10',1,1)
INSERT INTO billing VALUES ('2024-09-12', 100.01, 'Paid',3)
INSERT INTO cybersecurityincident VALUES ('DDOS Attack','Mitigated DDOS Attack','2024-02-20','Resolved',3)

/*Joel Robinson*/
INSERT INTO clients VALUES ('Joel','Robinson','9942-2398-348','JoelRobinson@SataliteofLove.com','Satalite Of Love, Gizmonic Institute, Orbit, Earth')
INSERT INTO account VALUES ('JoelMainAccount','2023-01-10',3)
INSERT INTO subscriptions VALUES ('2023-01-10',4,2)
INSERT INTO billing VALUES ('2024-01-10',50.20,'Paid',4)
INSERT INTO cybersecurityincident VALUES ('Worm Infection','Accidental Worm Leak from Deep13','2023-8-17','Workaround',4)

/*Crow T. Robot*/
INSERT INTO clients VALUES ('Crow','T. Robot','9942-2398-349','CrowT.Robot@SataliteofLove.com','Satalite Of Love, Gizmonic Institute, Orbit, Earth')
INSERT INTO account VALUES ('CrowsMainAccount','2023-01-10',4)
INSERT INTO subscriptions VALUES ('2023-01-10',5,2)
INSERT INTO billing VALUES ('2024-09-10',50.20,'Paid',5)

/*Crows other Account*/
INSERT INTO account VALUES ('ServoisaMoron','2023-03-14',4)
INSERT INTO subscriptions VALUES ('2023-03-14',6,1)
INSERT INTO billing VALUES ('2024-09-14',20.10,'Paid',6)

/*Tom Servo*/
INSERT INTO clients VALUES ('Tom','Servo','9942-2398-349','TomServo@SataliteofLove.com','Satalite Of Love, Gizmonic Institute, Orbit, Earth')
INSERT INTO account VALUES ('TomsMainAccount','2023-01-10',5)
INSERT INTO subscriptions VALUES ('2023-01-10',7,2)
INSERT INTO billing VALUES ('2024-09-10',50.20,'Paid',7)

/*Gypsy*/
INSERT INTO clients VALUES ('Gypsy','.','9942-1398-350','Gypsy@SataliteofLove.com','Satalite Of Love, Gizmonic Institute, Orbit, Earth')
INSERT INTO account VALUES ('Gypsy Account','2023-01-10',6)
INSERT INTO subscriptions VALUES ('2023-01-10',8,3)
INSERT INTO billing VALUES ('2024-09-10',99.99,'Unpaid',8)
INSERT INTO cybersecurityincident VALUES ('Virus','Intentional Sabotage from Deep13 to keep gypsys processor running at 30% capacity','2023-5-18','Unresolved',8)

/*Mike Nelson*/
INSERT INTO clients VALUES ('Mike','Nelson','9942-1398-351','MikeNelson@SataliteofLove.com','Satalite Of Love, Gizmonic Institute, Orbit, Earth')
INSERT INTO account VALUES ('MikesMainAccount','2024-4-20',7)
INSERT INTO subscriptions VALUES ('2024-4-20',9,2)
INSERT INTO billing VALUES ('2024-09-10',50.20,'Paid',9)

/*Selecting Data for checks*/
SELECT * FROM clients;
SELECT * FROM account;
SELECT * FROM billing;
SELECT * FROM Iservice;
SELECT * FROM subscriptions;
SELECT * FROM cybersecurityincident;

/*A View that shows the clients and their associated accounts*/
CREATE VIEW vw_ClientsAccounts AS
SELECT c.Fname, c.Lname, a.AccName	/*selects client names and the account name*/
FROM clients c	/*for each client*/
JOIN account a ON c.ClientID = a.ClientID
/*Will be usefull for finding users in the windows form application*/

/*Shows view*/
SELECT * FROM vw_ClientsAccounts
ORDER BY Fname;

/*drops view*/
DROP VIEW vw_ClientsAccounts

/*A View that Shows Accounts and the serivices that they are subscribed to*/
CREATE VIEW vw_AccountServices AS
SELECT a.AccName, se.Servname, se.servdesc	/*selects account name and it's respective services*/
FROM account a	/*as accoriding to the account ID*/
JOIN subscriptions su ON a.accountID = su.accountID	
JOIN iservice se ON su.serviceID = se.serviceID;
/*Usefull to find the which people are using what services in the windows from application*/

/*shows view*/
SELECT * FROM vw_AccountServices
ORDER BY AccName;

/*drops view*/
DROP VIEW vw_AccountServices

/* A view that displays billing infromation for all subscriptions*/
CREATE VIEW vw_BillingInformation AS
SELECT a.AccName, se.Servname, b.billdate, b.ammount, b.paymentstatus	/*Selects account name, serices and some billing details*/
FROM account a	/*as according to account*/
JOIN subscriptions su ON a.accountID = su.accountID
JOIN billing b ON su.subscriptionID = b.subscriptionID
JOIN iservice se ON su.serviceID = se.serviceID;
/*Could be used in the windows form application to see what people have or have not paid their subscriptions*/

/*Shows view*/
SELECT * FROM vw_BillingInformation
ORDER BY AccName;

/*drops view*/
DROP VIEW vw_BillingInformation

/*A View that displays all cyber security Incidents associated with accounts*/
CREATE VIEW vw_AccountSecurity AS
SELECT a.AccName, s.IncType, s.IncDesc, s.IncDate, s.ResolutionStatus	/*selects account name and incident details*/
FROM account a	/*as acorrding to account*/
JOIN cybersecurityincident s ON a.accountID = s.accountID
/*this could be used in the windows form application to find what issues affect people and which issues still need to be resolved*/

/*shows view*/
SELECT * FROM vw_AccountSecurity
Order By IncDate;

/*Drops view*/
DROP VIEW vw_AccountSecurity

/*A stored Porcedure that inserts a new client into the client table*/
CREATE PROCEDURE usp_InsertClient
	@Fname varchar(15),
	@Lname varchar(15),
	@Phone varchar(16),
	@Email varchar(45),
	@StAddress varchar(100)
AS
BEGIN
	INSERT INTO CLIENTS (Fname, Lname, Phone, Email, StAddress)
	VALUES (@Fname, @Lname, @Phone, @Email, @StAddress);
END;
/*this stored procedure could be used to add a new client directly from the windows form app
this could be very helpful to non tech savy users as they would not have to interact with the 
SQL database*/

/*Run the procedure with an example*/
EXEC usp_InsertClient 'Timmy', 'T Robot', 'no phone', 'no email known as of yet', 'Somewhere in deep space';

/*select statement to show that timmy has been added to clients*/
SELECT * FROM clients;

/*drops the procedure*/
DROP PROCEDURE usp_InsertClient

/*A Stored Procedure to udpate an account*/
CREATE PROCEDURE usp_UpdateAccount
	@AccountID INT,
	@AccName varchar(20),
	@LastModifiedDate date,
	@ClientID INT
AS
BEGIN
	UPDATE Account
	SET AccName = @AccName, LastModifiedDate = @LastModifiedDate, ClientID = @ClientID
	WHERE AccountID = @AccountID;
END;
/*this procedure will be used in the window form app to update
already existing accounts without having to go into SQl and drop tables
which could potentially risk data loss.*/

/*drops the procedure*/
drop procedure usp_UpdateAccount

/*Run the procedure with an example*/
EXEC usp_UpdateAccount 6, 'Servoisdoubledumb', '2023-03-14', 4;

/*Select statement to see the results of the testing*/
Select * from account

/*A stored proceudre that deletes a Cyber Security Incident by it's incidentID*/
CREATE PROCEDURE usp_DeleteIncident
	@IncidentID INT
AS
BEGIN
	DELETE FROM cybersecurityincident WHERE IncidentID = @IncidentID;
END;
/* this stored procedure could be usefull in the windows form applciation as
It could be used to delete resolved cyber security issues without having
to delete records in the SQL database*/

/*Runs the procedure with an example*/
EXEC usp_DeleteIncident 1;

/*view to see the results of the procedure*/
Select * FROM vw_AccountSecurity

/*Drops the procedure*/
DROP PROCEDURE usp_DeleteIncident

/*Trigger that automatically updates the "Last Modified date" field whenever an account is updated*/
CREATE TRIGGER trg_UpdateAccountModDate
ON Account
AFTER UPDATE /*After record in the accounts table is updated*/
AS
BEGIN
	UPDATE Account
	SET LastModifiedDate = GETDATE()	/*the last modified date will be set to the current date*/
	FROM Account a
	INNER JOIN inserted i ON a.AccountID = i.AccountID;		/*ensures that the table we modifed in the memmory is joined with the real table*/
END;
/*this trigger will be useful in the windows form application as it automatically changes the account modified date without
the data needed to be put in by hand. this enforces data integrity as it is now difficult to add fraudulent account modification
dates into the system*/

/*Drops the trigger*/
DROP TRIGGER trg_UpdateAccountModDate

/*Trigger that prevents the deletion of a client if they have one or more active accounts*/
CREATE TRIGGER trg_NoDeleteClient
ON Clients
INSTEAD OF DELETE	/*When a user tries to delete data, the data will not be deleted and instead:*/
AS
BEGIN
	IF EXISTS (SELECT 1 FROM deleted d JOIN Account a ON d.ClientID = a.ClientID)	/*The trigger will see if the client has one or more accounts*/
		BEGIN
			RAISERROR('You Cannot Delete A Client with One or More Active Accounts', 16, 1);	/*if so, an error message will appear*/
		END;
		ELSE	/*Otherwise*/
		BEGIN
			DELETE FROM Clients		/*The client record will be deleted*/
			WHERE ClientID IN (SELECT ClientID FROM deleted);
		END
END;
/*this will be used in the window form application to delete users who no longer use the service,
this in turn also enforces buissness policy on account deletion ensuring that those who do not 
have permsission to the SQl database cannot delete clients records*/

/*Dropping the trigger*/
DROP TRIGGER trg_NoDeleteClient

/*testing deleting the clients table*/
DELETE FROM clients WHERE clientID > 0;

/*checking to see if the clients table is still there*/
SELECT * FROM Clients
