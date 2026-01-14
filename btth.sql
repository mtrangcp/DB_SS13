create database SocialNetworkDB;
use SocialNetworkDB;
-- drop database SocialNetworkDB;

create table users(
	user_id  int primary key auto_increment,
    username varchar(50) not null,
    total_posts int default(0)
);
create table posts(
	post_id int primary key auto_increment,
    user_id int,
    content text not null,
    created_at  datetime default current_timestamp,
    
    constraint fk_posts_users foreign key(user_id) references users(user_id)
);
create table post_audits(
	audit_id  int primary key auto_increment,
    post_id int,
    old_content text not null,
    new_content text not null,
    changed_at datetime default current_timestamp,
    
    constraint fk_post_audits_posts foreign key(post_id) references posts(post_id)
);

INSERT INTO users (username, total_posts) VALUES 
('nguyenvana', 0), ('tranbinh', 0), ('lethid', 0), 
('hoangnam', 0), ('phamminh', 0), ('vuquang', 0), 
('dangtuyet', 0), ('buison', 0), ('doanthanh', 0), ('lyhai', 0);

INSERT INTO posts (user_id, content, created_at) VALUES 
(1, 'Chào mừng năm mới 2026!', '2026-01-01 08:00:00'),
(2, 'Hôm nay thời tiết Hà Nội rất đẹp.', '2026-01-05 09:15:00'),
(3, 'Chia sẻ lộ trình học SQL căn bản.', '2026-01-10 10:30:00'),
(4, 'Đánh giá công nghệ AI trong năm 2026.', '2026-01-12 14:00:00'),
(5, 'Cách nấu món phở truyền thống.', '2026-01-13 11:45:00'),
(6, 'Review phim mới ra rạp cuối tuần.', '2026-01-14 19:20:00'),
(7, 'Cần tìm đồng đội học nhóm MySQL.', '2026-01-14 20:00:00'),
(8, 'Ảnh chụp bình minh trên biển.', '2026-01-14 05:30:00'),
(9, 'Kinh nghiệm du lịch Sa Pa mùa tuyết.', '2026-01-14 16:10:00'),
(10, 'Chúc mọi người một ngày làm việc hiệu quả!', '2026-01-14 07:00:00');

INSERT INTO post_audits (post_id, old_content, new_content, changed_at) VALUES 
(1, 'Chào mừng 2026', 'Chào mừng năm mới 2026!', '2026-01-01 08:05:00'),
(2, 'Thời tiết đẹp', 'Hôm nay thời tiết Hà Nội rất đẹp.', '2026-01-05 09:20:00'),
(3, 'Lộ trình SQL', 'Chia sẻ lộ trình học SQL căn bản.', '2026-01-10 10:40:00'),
(4, 'Công nghệ AI', 'Đánh giá công nghệ AI trong năm 2026.', '2026-01-12 14:10:00'),
(5, 'Nấu phở', 'Cách nấu món phở truyền thống.', '2026-01-13 12:00:00'),
(6, 'Phim hay', 'Review phim mới ra rạp cuối tuần.', '2026-01-14 19:30:00'),
(7, 'Tìm đồng đội', 'Cần tìm đồng đội học nhóm MySQL.', '2026-01-14 20:05:00'),
(8, 'Ảnh biển', 'Ảnh chụp bình minh trên biển.', '2026-01-14 06:00:00'),
(9, 'Du lịch Sa Pa', 'Kinh nghiệm du lịch Sa Pa mùa tuyết.', '2026-01-14 16:30:00'),
(10, 'Chúc ngày mới', 'Chúc mọi người một ngày làm việc hiệu quả!', '2026-01-14 07:15:00');

-- Task 1 (BEFORE INSERT)
delimiter //
create trigger tg_CheckPostContent 
before insert on posts
for each row
begin
	if length(trim(new.content)) <= 0 then
		signal sqlstate '45000' set message_text = 'Nội dung bài viết không được để trống!';
	end if;
end //

insert into posts(user_id , content ) values(1, 'abccc');
select * from users;
select * from post_audits;
select * from posts;

-- Task 2 (AFTER INSERT)
create trigger tg_UpdatePostCountAfterInsert 
after insert on posts
for each row
begin
	update users 
    set total_posts = total_posts + 1
    where user_id = new.user_id;
end //

-- Task 3 (AFTER UPDATE)
create trigger tg_LogPostChanges  
after update on posts
for each row
begin
	insert into post_audits(post_id , old_content , new_content )
    values (new.post_id , old.content , new.content );
end //



-- Task 4 (AFTER DELETE)
create trigger tg_UpdatePostCountAfterDelete  
after insert on posts
for each row
begin
	update users 
    set total_posts = total_posts - 1
    where user_id = old.user_id;
end //







