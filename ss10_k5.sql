-- 1. Sử dụng lại database social_network_pro để thực hành
--  2) Tạo chỉ mục có tên idx_hometown trên cột hometown của bảng users

create index idx_hometown on users(hometown);

--    3) Thực hiện truy vấn với các yêu cầu sau:
-- Viết một câu truy vấn để tìm tất cả các người dùng (users) có hometown là "Hà Nội"

EXPLAIN ANALYZE
select * from users
where hometown = 'ha noi';

-- Kết hợp với bảng posts để hiển thị thêm post_id và content về các lần đăng bài. 
EXPLAIN ANALYZE
select u.full_name, p.post_id, p.content from users u
join posts p on p.user_id = u.user_id
where hometown = 'ha noi';

-- Sắp xếp danh sách theo username giảm dần và giới hạn kết quả chỉ hiển thị 10 bài đăng đầu tiên.
EXPLAIN ANALYZE
select u.full_name, p.post_id, p.content from users u
join posts p on p.user_id = u.user_id
where hometown = 'ha noi'
order by u.full_name desc
limit 10;




