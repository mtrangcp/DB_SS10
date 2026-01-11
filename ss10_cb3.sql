use social_network_pro;

-- Viết câu truy vấn Select tìm tất cả những User ở Hà Nội. Sử dụng EXPLAIN ANALYZE để kiểm tra truy vấn thực tế.
EXPLAIN ANALYZE
select * from users
where hometown = 'ha noi';

-- '-> Filter: (users.hometown = \'ha noi\')  (cost=2.75 rows=2.5) (actual time=0.0844..0.119 rows=8 loops=1)\n    
-- -> Table scan on users  (cost=2.75 rows=25) (actual time=0.0761..0.106 rows=25 loops=1)\n'

-- Tạo một chỉ mục có tên idx_hometown cho cột hometown của bảng User. 
create index idx_hometown on users(hometown);
-- '-> Index lookup on users using idx_hometown (hometown=\'ha noi\')  
-- (cost=1.43 rows=8) (actual time=0.0945..0.114 rows=8 loops=1)\n'

-- Hãy xóa chỉ mục idx_hometown khỏi bảng user.
drop index idx_hometown on users;