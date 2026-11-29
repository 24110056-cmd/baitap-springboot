<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; margin-top: 60px; background: #f4f6f9; }
        .box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 420px; text-align: center; }
        .btn { display: inline-block; margin-top: 15px; padding: 10px 18px; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; }
        .btn-cat { background: #0d6efd; margin-right: 8px; }
        .btn-user { background: #198754; }
        .btn-logout { background: #dc3545; margin-top: 20px; }
    </style>
</head>
<body>
<div class="box">
    <h2>Xin chào, ${user.fullName}!</h2>
    <p>Tên đăng nhập: <b>${user.username}</b></p>
    <p>Vai trò: <b>${user.role}</b></p>

    <!-- Chỉ hiển thị khi tài khoản là ADMIN -->
    <c:if test="${user.role == 'ADMIN'}">
        <div style="margin-top: 15px; padding-top: 15px; border-top: 1px solid #eee;">
            <p style="margin-bottom: 5px; color: #555;"><b>Bảng điều khiển Admin:</b></p>
            <a href="/admin/categories" class="btn btn-cat">Quản lý Category</a>
            <a href="/admin/users" class="btn btn-user">Quản lý User</a>
        </div>
    </c:if>

    <div>
        <a href="/logout" class="btn btn-logout">Đăng xuất (Logout)</a>
    </div>
</div>
</body>
</html>
