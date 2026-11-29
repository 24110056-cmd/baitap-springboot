<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Người dùng (Admin)</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f9; margin: 0; padding: 30px; }
        .container { max-width: 900px; margin: auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 20px; }
        .toolbar { display: flex; justify-content: space-between; margin-bottom: 15px; }
        .search-box input { padding: 8px 12px; border: 1px solid #ccc; border-radius: 4px; width: 250px; }
        .btn { display: inline-block; padding: 8px 14px; color: #fff; text-decoration: none; border-radius: 4px; border: none; cursor: pointer; font-size: 14px; }
        .btn-primary { background: #0d6efd; }
        .btn-success { background: #198754; }
        .btn-warning { background: #ffc107; color: #000; }
        .btn-danger { background: #dc3545; }
        .btn-secondary { background: #6c757d; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #dee2e6; padding: 10px 12px; text-align: left; }
        th { background: #212529; color: #fff; }
        tr:nth-child(even) { background: #f8f9fa; }
        .badge { padding: 4px 8px; border-radius: 4px; font-size: 12px; color: #fff; }
        .bg-danger { background: #dc3545; }
        .bg-secondary { background: #6c757d; }
        .pagination { list-style: none; display: flex; padding: 0; margin-top: 20px; gap: 5px; }
        .pagination a { padding: 6px 12px; border: 1px solid #dee2e6; text-decoration: none; color: #0d6efd; border-radius: 4px; }
        .pagination .active a { background: #0d6efd; color: #fff; border-color: #0d6efd; }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h2>Quản lý Người dùng (User)</h2>
        <div>
            <a href="/admin/categories" class="btn btn-primary">Quản lý Category</a>
            <a href="/home" class="btn btn-secondary">Trang chủ</a>
        </div>
    </div>

    <div class="toolbar">
        <form action="/admin/users" method="get" class="search-box">
            <input type="text" name="keyword" value="${keyword}" placeholder="Tìm theo username...">
            <button type="submit" class="btn btn-primary">Tìm</button>
        </form>
        <a href="/admin/users/add" class="btn btn-success">+ Thêm User</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Họ và tên</th>
                <th>Quyền (Role)</th>
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="u" items="${userPage.content}">
                <tr>
                    <td>${u.id}</td>
                    <td>${u.username}</td>
                    <td>${u.fullName}</td>
                    <td>
                        <span class="badge ${u.role == 'ADMIN' ? 'bg-danger' : 'bg-secondary'}">
                            ${u.role}
                        </span>
                    </td>
                    <td>
                        <a href="/admin/users/edit/${u.id}" class="btn btn-warning">Sửa</a>
                        <a href="/admin/users/delete/${u.id}" class="btn btn-danger"
                           onclick="return confirm('Bạn chắc chắn muốn xóa tài khoản này?');">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <c:if test="${userPage.totalPages > 0}">
        <ul class="pagination">
            <c:forEach begin="0" end="${userPage.totalPages - 1}" var="i">
                <li class="${userPage.number == i ? 'active' : ''}">
                    <a href="/admin/users?page=${i}&keyword=${keyword}">${i + 1}</a>
                </li>
            </c:forEach>
        </ul>
    </c:if>
</div>
</body>
</html>
