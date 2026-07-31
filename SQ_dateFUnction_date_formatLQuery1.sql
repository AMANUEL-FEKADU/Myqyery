-- format change

-- format, covert ,cast

select
OrderID,
CreationTime,
format(CreationTime,'dd') dd,
format(CreationTime,'ddd') ddd,
format(CreationTime,'dddd') dddd,
format(CreationTime,'MM') MM,
format(CreationTime,'MMM') MMM,
-- USA FORMAT
format(CreationTime,'MM/dd/yy') usaFrmat,
format(CreationTime,'dd/MM/yyyy') euroFrmat
from Sales.Orders;


-- show creation time as ---- day wed jan q1 20205 12:34:56 PM

select
CreationTime,
'Day '+FORMAT(CreationTime,'ddd MMM')+
' Q'+DATEname(QUARTER,CreationTime)+' '+
FORMAT(CreationTime,'yyyy hh:mm:ss tt')
from Sales.Orders;





