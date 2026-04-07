Câu 1 : Thông báo lỗi chỉ cần tồn tại trong 1 request.
Nếu dùng Session Scope → lỗi bị giữ lâu, đăng nhập đúng vẫn còn hiển thị → sai trải nghiệm.

Câu 2 : Đây là biến dùng chung cho toàn hệ thống.
Nếu dùng Session Scope:
Mỗi nhân viên có 1 biến riêng
Ví dụ: A thấy 3, B thấy 1 → không đúng tổng hệ thống

Câu 3 : Là lỗi khi nhiều thread cùng truy cập và cập nhật dữ liệu chung, dẫn đến kết quả sai.