-- 1 lấy danh mục nước giải khát 
select p.*
from Product p
join Category c on p.categoryID = c.categoryID
where c.categoryName = 'Nước giải khát'
  and p.price between 10000 and 50000
  and p.stock > 0;
  
  -- 2 khách hàng họ nguyễn ở hn 
select *
from Customer
where customerName like 'Nguyễn%'
   or address = 'Hà Nội';
   
   -- 3 lấy danh sách nhiều bảng 
select o.orderID, o.orderDate, o.status, c.customerName
from `Order` o
join Customer c on o.customerID = c.customerID
order by o.orderDate desc;

-- 4 in chi tiết hóa đơn 

select c.customerName, 
       o.orderDate, 
       p.productName, 
       od.quantity, 
       od.price
from `Order` o
join Customer c on o.customerID = c.customerID
join OrderDetail od on o.orderID = od.orderID
join Product p on od.productID = p.productID;

-- 5 khách hàng chưa từng mua hàng 

select *
from Customer
where customerID not in (
    select customerID
    from `Order`
);

