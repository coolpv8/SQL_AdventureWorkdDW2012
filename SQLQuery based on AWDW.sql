--1-Display all data from DimCustomer
SELECT *
FROM DimCustomer
--2-Display customers first name ,birthdate ,marrital status And gender from DimCustomer

SELECT FirstName,BirthDate,MaritalStatus,Gender
FROM DimCustomer

--3-Get customers whose yearly income is more than 60000
SELECT *
FROM DimCustomer
WHERE YearlyIncome > 60000

--4-Get all customers who have totalchildern <= 3
SELECT * 
FROM DimCustomer
WHERE TotalChildren <= 3

--5-List of customers who are married and have yearly income > one lakh
SELECT *
FROM DimCustomer
WHERE MaritalStatus = 'M' AND YearlyIncome > 100000

--6-List all male customers whose birthdate is greater than 1st jan 1970
SELECT * 
FROM DimCustomer
WHERE Gender = 'M' AND BirthDate > '1/1/1970'

--7-Get customers whose occupation is either professinal or management
SELECT * 
FROM DimCustomer
WHERE EnglishOccupation = 'Professional' OR EnglishOccupation = 'MANAGEMENT'

--8- Display accountkey , parentaccountkey  and account Discription from DimAccount 
--where parentaccountkey is not null
SELECT AccountKey,ParentAccountKey,AccountDescription
FROM DimAccount
WHERE ParentAccountKey IS NOT NULL

--9HA- Display product key and product name from DimProduct whose reorder point > 300 and color is black
SELECT ProductKey,EnglishProductName
FROM DimProduct
WHERE ReorderPoint > 300 AND Color = 'BLACK'

--10HA- Display all products who are silver in colour
SELECT EnglishProductName,Color
FROM DimProduct
WHERE Color = 'SILVER'

--11HA- Employees working in departments HumanResources And Sales.
SELECT *
FROM DimEmployee
where DepartmentName = 'Human Resources' OR DepartmentName = 'sales'

--12-All departments from DimEmployee
SELECT DISTINCT DepartmentName
FROM DimEmployee

--13- Display SalesOrderNumber , Productkey and Freight From FactResellerSales 
--Whose Freight > 15 and <100
SELECT SalesOrderLineNumber,ProductKey,Freight
FROM FactResellerSales
WHERE Freight > 15 AND Freight < 100

--OR
SELECT SalesOrderLineNumber,ProductKey,Freight
FROM FactResellerSales
WHERE Freight BETWEEN 15 AND 100

--14-All employees working in HR ,SALES, PURCHASING AND MARKETING
SELECT *
FROM DimEmployee
WHERE DepartmentName = 'HUMAN RESOURCES' 
OR DepartmentName = 'SALES' 
OR DepartmentName = 'MARKETING' 
OR DepartmentName = 'PURCHASING'
 --OR
SELECT *
FROM DimEmployee
WHERE DepartmentName IN ('HUMAN RESOURCES','SALES', 'MARKETING', 'PURCHASING')

--15-Display employeekey,parentEmployeeKey And DepartmentName of employees whose employee key is 
--1,19,276,105,73
SELECT EmployeeKey,ParentEmployeeKey,DepartmentName
FROM DimEmployee
WHERE EmployeeKey = 1 OR
EmployeeKey = 19 OR
EmployeeKey = 276 OR
EmployeeKey = 105 OR
EmployeeKey = 73 
--OR
SELECT EmployeeKey,ParentEmployeeKey,DepartmentName
FROM DimEmployee
WHERE EmployeeKey IN (1,19,276,105,73)

--16-All employees who are married and whose base rate is >10 and <25
SELECT *
FROM DimEmployee
WHERE MaritalStatus = 'M' AND BaseRate > 10.1 AND BaseRate < 24.99
--OR
SELECT *
FROM DimEmployee
WHERE MaritalStatus = 'M'
AND BaseRate BETWEEN 10 AND 25 

--17-All Married Male employees whose base rate is between 10 and 25
SELECT *
FROM DimEmployee
WHERE Gender = 'M' AND BaseRate BETWEEN 10 AND 25

--18-Display all customers whose FirstName starts with J
SELECT *
FROM DimEmployee
WHERE FirstName LIKE 'J%'

--19-Display all customers whose FirstName starts with J , E, C
SELECT *
FROM DimCustomer
WHERE FirstName LIKE '[JEC]%'

--20-Display customersName ,birthdate ,gender from DimCustomer
SELECT FirstName+' '+LastName CustomerName, Gender, BirthDate
FROM DimCustomer

--21--Display all products with their 'SubcategoryName'
SELECT DP.* , DPS.EnglishProductSubcategoryName Subcategory
FROM DimProduct DP
LEFT JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey

--22- Display all products along with their categoryname and subcategoryname
SELECT DP.ProductKey PRODUCT, DPC.EnglishProductCategoryName Category, DPS.EnglishProductSubcategoryName Subcategory
FROM DimProduct DP
LEFT JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
LEFT JOIN DimProductCategory DPC ON DPS.ProductCategoryKey = DPC.ProductCategoryKey

--23- Display Departmentwise employee count
SELECT DepartmentName, COUNT(*) TotalEmployees
FROM DimEmployee
GROUP BY DepartmentName

--24-ProductSubcategoryWise number of products from table DimProduct
SELECT EnglishProductSubcategoryName SUBCATEGORY, COUNT(*)TOTALPRODUCTS
FROM DimProduct DP
LEFT JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
GROUP BY EnglishProductSubcategoryName

--25HA-ProductSubcategoryWise number of products from table DimProduct whose SubcategoryKey Is Not null
SELECT EnglishProductSubcategoryName SUBCATEGORY, COUNT(*)TOTALPRODUCTS
FROM DimProduct DP
LEFT JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
WHERE EnglishProductSubcategoryName IS NOT NULL
GROUP BY EnglishProductSubcategoryName

--26HA-Display count of married female employees
SELECT Gender,MaritalStatus, COUNT(*) TOTALEMPLOYEES
FROM DimEmployee
WHERE Gender = 'F' AND MaritalStatus = 'M'
GROUP BY Gender,MaritalStatus

--27HA-Display Departmentwise count of married female employees
SELECT DepartmentName , COUNT(*) TOTALEMPLOYEES
FROM DimEmployee
WHERE Gender = 'F' AND MaritalStatus = 'M'
GROUP BY DepartmentName

--28-CustomersNameWise TotalSale And TotalFreight From FactInternetsales
SELECT DC.FirstName + ' ' + DC.LastName CustomerName,SUM(FIS.SalesAmount)TotalSales,SUM(FIS.Freight)
FROM FactInternetSales FIS
JOIN DimCustomer DC ON FIS.CustomerKey = DC.CustomerKey
GROUP BY DC.FirstName + ' ' + DC.LastName

--29HA-ProductWise TotalSales From FactInternetSales
SELECT DP.EnglishProductName, SUM(FIS.SalesAmount)TOTALSALES
FROM FactInternetSales FIS
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
GROUP BY DP.EnglishProductName

--30HA-ProductSubcategoryWise AverageSale From FactInternetSales
SELECT DPS.EnglishProductSubcategoryName SUBCATEGORY,AVG(FIS.SalesAmount)AverageSales
FROM FactInternetSales FIS
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
JOIN DimProductSubcategory DPS ON  DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
GROUP BY DPS.EnglishProductSubcategoryName

--31- CountryWise TotalSale In Descending  From FactResellerSales
SELECT DG.EnglishCountryRegionName COUNTRY,SUM(SalesAmount) TotalSale
FROM FactResellerSales FRS
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimGeography DG ON DR.GeographyKey = DG.GeographyKey
GROUP BY DG.EnglishCountryRegionName
ORDER BY 2 DESC --FOR SORTING AND 2 IS A COLUNM NUMBER

--32HA-CountryWise StateWise TotalSale From FactResellerSales (Hint Use Order by caluse)
SELECT DG.EnglishCountryRegionName COUNTRY,DG.StateProvinceName ,SUM(SalesAmount) TotalSale
FROM FactResellerSales FRS
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimGeography DG ON DR.GeographyKey = DG.GeographyKey
GROUP BY DG.EnglishCountryRegionName,DG.StateProvinceName
ORDER BY 1, 3 DESC


--33HA-CountryWise Resellerwise TotalSale From FactResellerSales (Hint Use Order by caluse)
SELECT DG.EnglishCountryRegionName CountryName,DR.ResellerName ,SUM(SalesAmount) TotalSale
FROM FactResellerSales FRS
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimGeography DG ON DR.GeographyKey = DG.GeographyKey
GROUP BY DG.EnglishCountryRegionName,DR.ResellerName
ORDER BY 1, 3 DESC

--34-FiscalYearWise EmployeesNameWise AverageSale From FactResellerSales
SELECT DD.FiscalYear FISCALYEAR, DE.FirstName+' '+DE.LastName EMPLOYEENAME,AVG(FRS.SalesAmount)AVERAGESALE
FROM FactResellerSales FRS
JOIN DimDate DD ON FRS.OrderDateKey = DD.DateKey
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
GROUP BY DD.FiscalYear,DE.FirstName+' '+DE.LastName
ORDER BY 1, 3 DESC

--35HA-SalesTerritoryGroupWise EmployeeWise CategoryWise Minimum And Maximum Sale From FactInternetSales
SELECT DST.SalesTerritoryGroup,DE.FirstName+' '+DE.LastName EmployeeName,
DPC.EnglishProductCategoryName CategoryName, MIN(FIS.SalesAmount) MinSale, MAX(FIS.SalesAmount) MaxSale
FROM FactInternetSales FIS
JOIN DimEmployee DE ON FIS.SalesTerritoryKey = DE.SalesTerritoryKey
JOIN DimSalesTerritory DST ON DE.SalesTerritoryKey = DST.SalesTerritoryKey
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
JOIN DimProductCategory DPC ON DPS.ProductCategoryKey = DPC.ProductCategoryKey
GROUP BY DST.SalesTerritoryGroup, DE.FirstName+' '+DE.LastName,DPC.EnglishProductCategoryName
ORDER BY 4 DESC,5

--36HA-Categorywise SubcategoryWise TotalSale for selected calender year From FIS
select DD. CalendarYear CalenderYear, DC. EnglishProductCategoryName ProductCategoryName,
DS. EnglishProductSubcategoryName ProductSubcategoryName,sum (FIS.SalesAmount)TotalSales
from FactInternetSales FIS
join DimDate DD on FIS.ShipDatekey =  DD.Datekey
Join DimProduct DP on FIS.Productkey = DP.Productkey 
join DimProductSubcategory DS on DP.ProductSubcategorykey = DS.ProductSubcategorykey 
join DimProductCategory DC on DS. ProductCategorykey = DC.ProductCategorykey
group by DC.EnglishProductCategoryName,DS.EnglishProductSubcategoryName,DD.CalendarYear 
order by 1 desc

--37Display SalesTerritoryCountrywise resellarwise totaldiscount given for each year
SELECT DD.CalendarYear,DST.SalesTerritoryCountry,DR.ResellerName,SUM(FRS.DiscountAmount)TOTALDISCOUNT
FROM FactResellerSales FRS
JOIN DimDate DD ON FRS.OrderDateKey = DD.DateKey
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimSalesTerritory DST ON FRS.SalesTerritoryKey = DST.SalesTerritoryKey
GROUP BY DD.CalendarYear,DST.SalesTerritoryCountry,DR.ResellerName
ORDER BY 1 DESC,2,4 DESC

--OR

SELECT YEAR(FRS.OrderDate) YEAR,DST.SalesTerritoryCountry,DR.ResellerName,SUM(FRS.DiscountAmount)TOTALDISCOUNT
FROM FactResellerSales FRS
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimSalesTerritory DST ON FRS.SalesTerritoryKey = DST.SalesTerritoryKey
GROUP BY FRS.OrderDate,DST.SalesTerritoryCountry,DR.ResellerName
ORDER BY 1 DESC,2,4 DESC


--38-Display  SalesOrderNumber, SalesOrderLineNumber , AmountDue From FIS
SELECT SalesOrderNumber, SalesOrderLineNumber,SalesAmount+TaxAmt+Freight AmountDue
FROM FactInternetSales

--display customerwise SALESORDERWISE total sales for selected year from FIS

--39-Display EmployeeKey, Employee's FullName , DepartmentName and ManagerName From DimEmployee
SELECT DE.EmployeeKey,DE.FirstName+' '+DE.LastName EMPLOYEENAME,DE.DepartmentName,DEMP.FirstName+' '+DEMP.LastName MANAGERNAME
FROM DimEmployee DE
LEFT JOIN DimEmployee DEMP ON DE.ParentEmployeeKey = DEMP.EmployeeKey
--WHERE DE.EmployeeKey = 1

--40-Display ManagerName and TotalEmployees Reporting To That Manager 
SELECT DEMP.FirstName+' '+DEMP.LastName MANAGERNAME, COUNT(DE.EmployeeKey) EMPCOUNT
FROM DimEmployee DE
JOIN DimEmployee DEMP ON DE.ParentEmployeeKey = DEMP.EmployeeKey
GROUP BY DEMP.FirstName+' '+DEMP.LastName
ORDER BY 2 DESC

--41-Find the name  of  customers who has registered more than 60 orders From FIS
SELECT DC.FirstName+' '+DC.LastName CUSTOMERNAME,COUNT( DISTINCT FIS.SalesOrderNumber) ORDECOUNT
FROM FactInternetSales FIS
JOIN DimCustomer DC ON FIS.CustomerKey = DC.CustomerKey
GROUP BY DC.FirstName+' '+DC.LastName
HAVING COUNT( DISTINCT FIS.SalesOrderNumber) > 25
ORDER BY 2 DESC

--42HA-Find name of customers who had placed orders more than one time From FIS
SELECT DC.FirstName+' '+DC.LastName CUSTOMERNAME,COUNT(FIS.SalesOrderNumber) ORDECOUNT
FROM FactInternetSales FIS
JOIN DimCustomer DC ON FIS.CustomerKey = DC.CustomerKey
GROUP BY DC.FirstName+' '+DC.LastName
HAVING COUNT(FIS.SalesOrderNumber) > 1
ORDER BY 2 DESC

--43HA- Display categorywise Employeewise Total Sales Having Totalsales > 200000 From FIS
SELECT DPC.EnglishProductCategoryName CATEGORYNAME,DE.FirstName+' '+DE.LastName EMPLOYEENAME,SUM(FIS.SalesAmount) TOTALSALES
FROM FactInternetSales FIS
JOIN DimSalesTerritory DST ON FIS.SalesTerritoryKey = DST.SalesTerritoryKey
JOIN DimEmployee DE ON DST.SalesTerritoryKey = DE.SalesTerritoryKey
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
JOIN DimProductCategory DPC ON DPS.ProductCategoryKey = DPC.ProductCategoryKey
GROUP BY DPC.EnglishProductCategoryName, DE.FirstName+' '+DE.LastName
HAVING SUM(FIS.SalesAmount) > 200000
ORDER BY 3 DESC

--44- Which are the top 10 selling products from FactInternetSales
SELECT TOP 10 DP.EnglishProductName ProductName,ROUND(SUM(FIS.SalesAmount),2)TotalSale --QUAMA SAPERATED
FROM FactInternetSales FIS
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
GROUP BY DP.EnglishProductName
ORDER BY 2 DESC

--45HA-Which are the top 25 selling products in FactResellarSales
SELECT TOP 25 DP.EnglishProductName PRODUCTNAME, ROUND(SUM(FRS.SalesAmount),2)TOTALSALES
FROM FactResellerSales FRS
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
GROUP BY DP.EnglishProductName
ORDER BY 2 DESC

--46-Create the output which will give me top 3 products by EmployeeFullName from
--FactResellerSales for fiscal year 2007
WITH EmployeeProductList AS
(
SELECT DP.EnglishProductName PRODUCTNAME,DE.FirstName+' '+DE.LastName EMPNAME,SUM(FRS.SalesAmount)TOTALSALES
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
JOIN DimDate DD ON FRS.OrderDateKey = DD.DateKey
WHERE DD.FiscalYear = 2007
GROUP BY DP.EnglishProductName, DE.FirstName+' '+DE.LastName
), SortedEmployeeProductList AS
(
SELECT EPL.EMPNAME,EPL.PRODUCTNAME,EPL.TOTALSALES,
ROW_NUMBER() OVER(PARTITION BY EPL.EMPNAME ORDER BY EPL.TOTALSALES DESC) SERIALNUMBER
FROM EmployeeProductList EPL
)
SELECT SEPL.SERIALNUMBER,SEPL.PRODUCTNAME, SEPL.EMPNAME,SEPL.TOTALSALES
FROM SortedEmployeeProductList SEPL
WHERE SEPL.SERIALNUMBER <=3

--OR

WITH EmployeeProductList AS
(
SELECT DP.EnglishProductName PRODUCTNAME,DE.FirstName+' '+DE.LastName EMPNAME,SUM(FRS.SalesAmount)TOTALSALES,
ROW_NUMBER() OVER(PARTITION BY  DE.FirstName+' '+DE.LastName ORDER BY SUM(FRS.SalesAmount)DESC)SERIALNUMBER
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
JOIN DimDate DD ON FRS.OrderDateKey = DD.DateKey
WHERE DD.FiscalYear = 2007
GROUP BY DP.EnglishProductName, DE.FirstName+' '+DE.LastName
)
SELECT SEPL.SERIALNUMBER,SEPL.PRODUCTNAME, SEPL.EMPNAME,SEPL.TOTALSALES
FROM EmployeeProductList SEPL
WHERE SEPL.SERIALNUMBER <=3

--47HA-Subcategorywise top 2 Selling  products from FactInternetSales
WITH SUBCATEGORYWISEPRODUCTLIST AS
(SELECT DPS.EnglishProductSubcategoryName SUBCATEGORY,DP.EnglishProductName, SUM(FIS.SalesAmount)TOTALSALE,
ROW_NUMBER() OVER (PARTITION BY DPS.EnglishProductSubcategoryName ORDER BY SUM(FIS.SalesAmount)DESC)RANK
FROM FactInternetSales FIS
JOIN DimProduct DP ON FIS.ProductKey = DP.ProductKey
JOIN DimProductSubcategory DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
GROUP BY DPS.EnglishProductSubcategoryName,DP.EnglishProductName
)
SELECT SPL.RANK,SPL.SUBCATEGORY,SPL.EnglishProductName,SPL.TOTALSALE
FROM SUBCATEGORYWISEPRODUCTLIST SPL
WHERE SPL.RANK <=2

--48-create output from FRS to list the Products where Products TotalSale < average sale per product
WITH PRODUCTLIST AS
(SELECT DP.EnglishProductName, SUM(FRS.SalesAmount) TOTALSALE
FROM FactResellerSales FRS
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
GROUP BY DP.EnglishProductName
),AVERAGEPRODUCTLIST AS
(SELECT AVG(PL.TOTALSALE)AVERAGESALEPERPRODUCT
FROM PRODUCTLIST PL
)
SELECT PL.EnglishProductName,PL.TOTALSALE,APL.AVERAGESALEPERPRODUCT
FROM PRODUCTLIST PL,AVERAGEPRODUCTLIST APL
CROSS JOIN AVERAGEPRODUCTLIST
WHERE TOTALSALE < APL.AVERAGESALEPERPRODUCT
ORDER BY 2 DESC

--49HA-Give me the list of  countries whose sales is greater than AverageSalepercountry from FactResellerSales
WITH COUNTRYLIST AS
(SELECT DG.EnglishCountryRegionName COUNTRYNAME, SUM(FRS.SalesAmount)TOTALSALE
FROM FactResellerSales FRS
JOIN DimReseller DR ON FRS.ResellerKey = DR.ResellerKey
JOIN DimGeography DG ON DR.GeographyKey = DG.GeographyKey
GROUP BY DG.EnglishCountryRegionName
),AVERAGESALEPERCOUNTRY AS
(SELECT AVG(TOTALSALE)AVERAGESALEPERCOUNTRY
FROM COUNTRYLIST CL
)
SELECT CL.COUNTRYNAME,FORMAT(CL.TOTALSALE,'N2')TOTALSALE,FORMAT(ACL.AVERAGESALEPERCOUNTRY,'N2')AVERAGESALEPERCOUNTRY
FROM COUNTRYLIST CL,AVERAGESALEPERCOUNTRY ACL
CROSS JOIN AVERAGESALEPERCOUNTRY
WHERE CL.TOTALSALE > ACL.AVERAGESALEPERCOUNTRY
ORDER BY 1 DESC

--50- From FactInternetSales Each Employees highest and lowest selling Product For Given Year
WITH EMPLOYEEPRODUCTLIST AS
(
SELECT DE.FirstName+' '+DE.LastName EMPLOYEENAME,DP.EnglishProductName ,SUM(FRS.SalesAmount)TOTALSALE 
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
WHERE YEAR(FRS.OrderDate) = 2007
GROUP BY DE.FirstName+' '+DE.LastName, DP.EnglishProductName
),EMPLYEEPRODUCTLISTASC AS
( 
SELECT EPL.EMPLOYEENAME,EPL.EnglishProductName,EPL.TOTALSALE,
ROW_NUMBER() OVER (PARTITION BY EPL.EMPLOYEENAME ORDER BY EPL.TOTALSALE )SERIALNUMBER
FROM EMPLOYEEPRODUCTLIST EPL
),EMPLYEEPRODUCTLISTDESC AS
( 
SELECT EPL.EMPLOYEENAME,EPL.EnglishProductName,EPL.TOTALSALE,
ROW_NUMBER() OVER (PARTITION BY EPL.EMPLOYEENAME ORDER BY EPL.TOTALSALE DESC )SERIALNUMBER
FROM EMPLOYEEPRODUCTLIST EPL
)SELECT EPLA.EMPLOYEENAME,EPLA.EnglishProductName LOWESTSELLINGPRODUCT,FORMAT(EPLA.TOTALSALE,'N2') LOWESTSALE,
EPLD.EnglishProductName HIGHESTSELLINGPRODUCT,FORMAT(EPLD.TOTALSALE,'N2') HIGHESTSALE
FROM EMPLYEEPRODUCTLISTASC EPLA
JOIN EMPLYEEPRODUCTLISTDESC EPLD ON EPLA.EMPLOYEENAME = EPLD.EMPLOYEENAME
WHERE EPLA.SERIALNUMBER = 1 AND EPLD.SERIALNUMBER = 1
ORDER BY 5 DESC




--51HA- From FactResellerSales  display only those employees selling highest and lowest  Product for a selected year
WITH ProductList AS
(
SELECT DE.FirstName+' '+DE.LastName EmpName,DP.EnglishProductName,SUM(FRS.SalesAmount)TotalSale
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
WHERE YEAR(FRS.OrderDate) = 2008
GROUP BY DE.FirstName+' '+DE.LastName, DP.EnglishProductName 
),
ProductListASC AS
(
SELECT PL.EmpName ,PL.EnglishProductName,PL.TotalSale,
ROW_NUMBER() OVER (ORDER BY PL.Totalsale)SerialNumber
FROM ProductList PL
),ProductListDESC AS
(
SELECT PL.EmpName, PL.EnglishProductName,PL.TotalSale,
ROW_NUMBER() OVER (ORDER BY PL.Totalsale DESC)SerialNumber
FROM ProductList PL
)
SELECT PLA.EmpName, PLA.EnglishProductName LowestSellingProduct,FORMAT(PLA.TotalSale,'N2') LowestSale,PLD.EmpName,
PLD.EnglishProductName HighestSellingProduct,FORMAT(PLD.TotalSale,'N2') HighestSale
FROM ProductListASC PLA
CROSS JOIN ProductListDESC PLD
WHERE PLA.SerialNumber = 1 AND PLD.SerialNumber = 1

--52HA-Display yearwise highest and lowest selling product along with the employeename From FIS

WITH ProductList AS
(
SELECT DE.FirstName+' '+DE.LastName EmpName,DD.CalendarYear YEAR,DP.EnglishProductName,SUM(FRS.SalesAmount)TotalSale
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
JOIN DimProduct DP ON FRS.ProductKey = DP.ProductKey
JOIN DimDate DD ON FRS.OrderDateKey = DD.DateKey
GROUP BY DE.FirstName+' '+DE.LastName, DP.EnglishProductName,DD.CalendarYear 
),
ProductListASC AS
(
SELECT PL.EmpName,PL.YEAR ,PL.EnglishProductName,PL.TotalSale,
ROW_NUMBER() OVER (PARTITION BY PL.YEAR  ORDER BY PL.Totalsale)SerialNumber
FROM ProductList PL
),ProductListDESC AS
(
SELECT PL.EmpName,PL.YEAR, PL.EnglishProductName,PL.TotalSale,
ROW_NUMBER() OVER (PARTITION BY PL.YEAR  ORDER BY PL.Totalsale)SerialNumber
FROM ProductList PL
)
SELECT PLA.EmpName,PLA.YEAR, PLA.EnglishProductName LowestSellingProduct,FORMAT(PLA.TotalSale,'N2') LowestSale,
PLD.EnglishProductName HighestSellingProduct,FORMAT(PLD.TotalSale,'N2') HighestSale
FROM ProductListASC PLA
JOIN ProductListDESC PLD ON PLA.YEAR = PLD.YEAR
WHERE PLA.SerialNumber = 1 AND PLD.SerialNumber = 1
ORDER BY 2

--53-Display MonthNo and MonthName whose Total Sales < Average Sale for Month  
--for user selected Year from FactResellersSales
WITH MONTHLIST AS
(
SELECT MONTH(FRS.OrderDate) MONTHNUMBER,FORMAT(FRS.OrderDate,'MMM') MONTH,SUM(FRS.SALESAMOUNT) TOTALSALE
FROM FactResellerSales FRS
WHERE YEAR(FRS.ORDERDATE) = 2007
GROUP BY MONTH(FRS.ORDERDATE), FORMAT(FRS.ORDERDATE,'MMM')
), AVERAGEMONTHLIST AS
(
SELECT AVG(ML.TOTALSALE) AVERAGESALEFORMONTH
FROM MONTHLIST ML
)
SELECT ML.MONTHNUMBER, ML.MONTH,ML.TOTALSALE,AML.AVERAGESALEFORMONTH
FROM MONTHLIST ML, AVERAGEMONTHLIST AML
WHERE ML.TOTALSALE < AML.AVERAGESALEFORMONTH
ORDER BY 1


--55-Find out the contribution of each employee towards the total sales from FRS for selected year
WITH EMPLOYEELIST AS 
(
SELECT DE.FirstName+' '+LastName EMP_NAME, SUM(FRS.SalesAmount) TOTALSALES
FROM FactResellerSales FRS
JOIN DimEmployee DE ON FRS.EmployeeKey = DE.EmployeeKey
WHERE YEAR(FRS.ORDERDATE) = 2007
GROUP BY DE.FirstName+' '+LastName
), YEARSALE AS
(
SELECT SUM(EL.TOTALSALES) YEARLYSALE 
FROM EMPLOYEELIST EL
)
SELECT EL.EMP_NAME,FORMAT(EL.TOTALSALES,'N2') EMP_SALE,FORMAT(YS.YEARLYSALE,'N2')YEARLYSALE,
(EL.TOTALSALES/YS.YEARLYSALE*100) EMP_CONTRI
FROM EMPLOYEELIST EL,YEARSALE YS
ORDER BY 4 DESC
--for user selected Year from FactResellersSales

--54-Find out the contribution of each employee towards the total sales from FRS for year 2007
--55-Find out the contribution of each employee towards the total sales from FRS for selected year
--56-Give the Customer names that contribute 80% of the total sale from FIS for given year
with CustomerList as
(
select DC.CustomerKey,DC.FirstName+' '+DC.LastName CustomerName, SUM(FIS.SalesAmount) TotalSale
from FactInternetSales FIS
join DimCustomer DC on FIS.CustomerKey = DC.CustomerKey
join DimDate DD on FIS.OrderDateKey = DD.DateKey
where dd.CalendarYear = 2007
group by DC.FirstName+' '+DC.LastName, DC.CustomerKey
), YearlySale as
( select CL.CustomerKey,SUM(CL.TotalSale) YearlySale
from CustomerList CL 
), CumulativeSale as(
select CL.CustomerKey,CL.CustomerName, CL.TotalSale,
SUM(CL.TotalSale) OVER (ORDER BY CL.TotalSale DESC,CL.CustomerKey)CumSale
from CustomerList CL
)
select CS.CustomerName,FORMAT(CS.TotalSale,'N2')CustomerSale,FORMAT(CS.CumSale,'N2')CumulativeSale,
FORMAT(YS.YearlySale,'N2') YearlySale,FORMAT(0.8*YS.YearlySale,'N2')EightyPercentSale
from YearlySale YS,CumulativeSale CS
where CS.CumSale < 0.8*YS.YearlySale 

--57-Top 3 performing employees by freight cost for given year from FRS

--58-Find the bottom 2 products per customer based on Sales Amount from FIS

with CustomerList as 
(select DC.CustomerKey,DC.FirstName+' '+DC.LastName CustomerName, DP.EnglishProductName, SUM(FIS.SalesAmount) TotalSale
FROM FactInternetSales FIS
join DimCustomer DC on FIS.CustomerKey = DC.CustomerKey
join DimProduct DP on FIS.ProductKey = DP.ProductKey
group by DC.CustomerKey, DC.FirstName+' '+DC.LastName, DP.EnglishProductName
),BottomProdustList as
( select CL.CustomerKey,CL.CustomerName,CL.EnglishProductName,CL.TotalSale,
ROW_NUMBER() OVER (PARTITION BY CL.CustomerName ORDER BY Totalsale) SerialNumber
from CustomerList CL
)
select BPL.CustomerKey,BPL.CustomerName,BPL.EnglishProductName,BPL.TotalSale
from BottomProdustList BPL
where SerialNumber > 2










--59-Country with the Sale in the range of +/- 30% of average sale per country








--from FactResellersSales for year 2008.
--60-Top 2 countries based on Order Count from FRS for each calendar year .
--61-Category-wise Sale along with deviation % wrt average sale per category from FIS for year 2008 ...
--62-Top 30% products in each Category by their Sale for year 2008...