<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin Người dùng</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f9; display: flex; justify-content: center; margin-top: 50px; }
        .box { background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 420px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], select { width: 100%; padding: 8px 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn { padding: 9px 16px; color: #fff; text-decoration: none; border-radius: 4px; border: none; cursor: pointer; font-size: 14px; }
        .btn-primary { background: #0d6efd; }
        .btn-secondary { background: #6c757d; }
    </style>
</head>
<body>
<div class="box">
    <h2>${user.id == null ? 'Thêm mới' : 'Cập nhật'} Người dùng</h2>
    <form action="/admin/users/save" method="post">
        <input type="hidden" name="id" value="${user.id}">
        <div class="form-group">
            <label>Username:</label>
            <input type="text" name="username" value="${user.username}" required>
        </div>
        <div class="form-group">
            <label>Password:</label>
            <input type="text" name="password" value="${user.password}" required>
        </div>
        <div class="form-group">
            <label>Họ và tên:</label>
            <input type="text" name="fullName" value="${user.fullName}">
        </div>
        <div class="form-group">
            <label>Quyền (Role):</label>
            <select name="role">
                <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">Lưu lại</button>
        <a href="/admin/users" class="btn btn-secondary">Hủy</a>
    </form>
</div>
</body>
</html>
