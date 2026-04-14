-- Hiện trạng & Nỗi đau: Bảng USERS của hệ thống hiện đang có 2 triệu bản ghi. Cột Phone ban đầu được thiết kế với kiểu dữ liệu là INT. 
-- Tuy nhiên, kiểu INT sẽ tự động cắt bỏ số 0 ở đầu (ví dụ 098 biến thành 98).
-- Khách hàng liên tục phàn nàn vì không thể đăng nhập. Sếp yêu cầu bạn phải đổi kiểu dữ liệu của cột này sang VARCHAR(15).

-- Giải Pháp 1 : ALTER trực tiếp cột
ALTER TABLE USERS 
MODIFY Phone VARCHAR(15);

-- Đổi kiểu dữ liệu thành VARCHAR
-- Giải pháp 1 ALTER trực tiếp đơn giản , nhưng với bảng lớn có thể gây khóa bảng, chậm, dễ downtime và không khôi phục được số 0 đầu

-- Giải pháp 2 :
ALTER TABLE USERS 
DROP COLUMN Phone;

ALTER TABLE USERS 
ADD COLUMN Phone VARCHAR(15);
-- Giải pháp này không khuyến khích dùng vì toàn bộ 2 triệu số điện thoại hiện có sẽ bị xóa sạch vĩnh viễn