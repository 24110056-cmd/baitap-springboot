<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin Category</title>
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
    <h2>${category.id == null ? 'Thêm mới' : 'Cập nhật'} Category</h2>
    <form action="/admin/categories/save" method="post">
        <input type="hidden" name="id" value="${category.id}">
        <div class="form-group">
            <label>Tên danh mục:</label>
            <input type="text" name="name" value="${category.name}" required>
        </div>
        <div class="form-group">
            <label>Trạng thái:</label>
            <select name="status">
                <option value="1" ${category.status == 1 ? 'selected' : ''}>Hoạt động</option>
                <option value="0" ${category.status == 0 ? 'selected' : ''}>Khóa</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">Lưu lại</button>
        <a href="/admin/categories" class="btn btn-secondary">Hủy</a>
    </form>
</div>
</body>
</html>
