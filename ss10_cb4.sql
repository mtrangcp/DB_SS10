-- 1. Sử dụng lại database social_network_pro  để thực hành

-- 2. Tạo chỉ mục phức hợp (Composite Index)
-- Tạo một truy vấn để tìm tất cả các bài viết (posts) trong năm 2026 của người dùng có user_id là 1. 
-- Trả về các cột post_id, content, và created_at.

EXPLAIN ANALYZE
select post_id, content, created_at 
from posts 
where created_at like '2026%' and user_id = 1;

-- Tạo chỉ mục phức hợp với tên idx_created_at_user_id trên bảng posts sử dụng các cột created_at và user_id.
create index idx_created_at_user_id on posts(user_id, created_at);

-- 3. Tạo chỉ mục duy nhất (Unique Index)
-- Tạo một truy vấn để tìm tất cả các người dùng (users) có email là 'an@gmail.com'. Trả về các cột user_id, username, và email.
EXPLAIN ANALYZE
select user_id, username, email from users where email = 'an@gmail.com';

-- Tạo chỉ mục duy nhất với tên idx_email trên cột email trong bảng users.
create index idx_email on users(email);

-- 4. Xóa chỉ mục
-- Xóa chỉ mục idx_created_at_user_id khỏi bảng posts.
drop index idx_created_at_user_id on posts;
-- Xóa chỉ mục idx_email khỏi bảng users
drop index idx_email on users;
