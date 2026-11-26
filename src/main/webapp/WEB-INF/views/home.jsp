<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; margin-top: 60px; background: #f4f6f9; }
        .box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 400px; text-align: center; }
        .btn-logout { display: inline-block; margin-top: 20px; padding: 10px 20px; background: #dc3545; color: white; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
<div class="box">
    <h2>Xin chào, ${user.fullName}!</h2>
    <p>Tên đăng nhập: <b>${user.username}</b></p>
    <p>Vai trò: <b>${user.role}</b></p>
    <a href="/logout" class="btn-logout">Đăng xuất (Logout)</a>
</div>
</body>
</html>
