<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách đơn hàng</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }
        h2, h3 {
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #f0f0f0;
        }
        .total {
            font-size: 1.2em;
            color: #0066cc;
            margin-top: 20px;
        }
        a {
            color: #d32f2f;
            text-decoration: none;
            font-weight: bold;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<!-- Lời chào từ Session Scope -->
<h2>Xin chào, ${sessionScope.loggedUser}!
    Vai trò: ${sessionScope.role}</h2>

<!-- Bảng danh sách đơn hàng từ Request Scope -->
<table>
    <thead>
    <tr>
        <th>Mã đơn</th>
        <th>Sản phẩm</th>
        <th>Tổng tiền</th>
        <th>Ngày đặt</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${requestScope.orders}" var="order">
        <tr>
            <td>${order.orderId}</td>
            <td>${order.productName}</td>
            <td>
                <!-- Định dạng tiền tệ VNĐ bằng fmt -->
                <fmt:formatNumber value="${order.totalAmount}"
                                  type="currency"
                                  currencySymbol="₫"
                                  groupingUsed="true"/>
            </td>
            <td>
                <!-- Định dạng ngày tháng bằng fmt -->
                <fmt:formatDate value="${order.orderDate}"
                                pattern="dd/MM/yyyy"/>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<!-- Tổng lượt xem từ Application Scope -->
<div class="total">
    <strong>Tổng lượt xem đơn hàng toàn hệ thống:</strong>
    ${applicationScope.totalViewCount != null ? applicationScope.totalViewCount : 0}
</div>

<br>
<a href="logout">Đăng xuất</a>

</body>
</html>