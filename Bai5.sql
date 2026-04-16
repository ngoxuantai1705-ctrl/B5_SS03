-- xem giỏ hàng của người dùng có id = 101
select productid, quantity, addeddate
from cart_items
where userid = 101;

-- Thay vì sử dụng lệnh update để lưu một giá trị vô nghĩa, hệ thống sẽ thực thi lệnh delete
-- Thay vì insert dòng mới gây trùng lặp, hệ thống sử dụng lệnh update để cộng dồn số lượng (set quantity = quantity + n).
-- Mọi thao tác update, view, và delete đều phải đi kèm điều kiện where userid = ...
update cart_items
set quantity = quantity + 1
where userid = 101 and productid = 5;


update cart_items
set quantity = 5
where userid = 101 and productid = 5;


delete from cart_items
where userid = 101 and productid = 5 and quantity <= 0;


delete from cart_items
where userid = 101 and productid = 5;