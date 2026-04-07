Câu 1 : XSS (Cross-Site Scripting) là lỗ hổng cho phép chèn mã JavaScript vào trang web và thực thi trên trình duyệt người dùng.

So sánh:

Input:

<script>alert(1)</script>
Dùng ${keyword}:
<script>alert(1)</script>

-> Trình duyệt thực thi → bị hack

Dùng <c:out value="${keyword}"/>:
&lt;script&gt;alert(1)&lt;/script&gt;

-> Hiển thị dạng text → an toàn


Câu 2 : <c:if>: dùng cho điều kiện đơn lẻ
<c:choose>: giống if-else-if-else, dùng khi có nhiều nhánh
Trong bài này:
Giá vé và Vé còn lại có nhiều trường hợp
-> Nên dùng <c:choose> để code rõ ràng, dễ đọc


Câu 3 : Tự động thêm context path cho URL
So sánh:
Hardcode:
href="/events/1/book"
Dùng <c:url>:
<c:url value="/events/${event.id}/book"/>

-> Nếu deploy app tại /ticketing:

Hardcode → sai URL
<c:url> → /ticketing/events/1/book (đúng)