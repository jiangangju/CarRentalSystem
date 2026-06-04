<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>车辆管理 - 后台管理系统</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; }
        .container { max-width: 1400px; margin: 0 auto; }
        .header { background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(10px); border-radius: 15px; padding: 20px 30px; margin-bottom: 20px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1); display: flex; justify-content: space-between; align-items: center; }
        .header h1 { color: #667eea; font-size: 28px; display: flex; align-items: center; gap: 10px; }
        .btn { padding: 10px 20px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 8px; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; cursor: pointer; transition: all 0.3s ease; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-secondary { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .btn-success { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
        .btn-danger { background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%); }
        .btn-sm { padding: 6px 12px; font-size: 14px; }
        .alert { padding: 15px 20px; border-radius: 8px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; background: rgba(255, 255, 255, 0.95); }
        .alert-success { border-left: 4px solid #38ef7d; color: #0a5; }
        .alert-danger { border-left: 4px solid #ee5a6f; color: #c00; }
        .search-bar { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 20px; margin-bottom: 20px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1); }
        .search-form { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
        .search-input, select { padding: 12px 15px; border: 2px solid #e1e1e1; border-radius: 8px; font-size: 16px; }
        .search-input:focus, select:focus { outline: none; border-color: #667eea; }
        .content-card { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 20px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1); }
        .table-wrapper { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        thead { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        th { padding: 15px; text-align: left; font-weight: 600; }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        tbody tr { transition: all 0.3s ease; }
        tbody tr:hover { background: #f8f9fa; }
        .badge { padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: 600; display: inline-block; color: white; }
        .badge-available { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
        .badge-rented { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); }
        .badge-maintenance { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .action-buttons { display: flex; gap: 5px; }
        .empty-state { text-align: center; padding: 40px; color: #999; }
        .empty-state i { font-size: 48px; margin-bottom: 15px; color: #ddd; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-car-side"></i>车辆管理</h1>
            <div style="display: flex; gap: 10px;">
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>返回首页</a>
                <a href="${pageContext.request.contextPath}/admin/car?action=add" class="btn btn-success"><i class="fas fa-plus"></i>添加车辆</a>
            </div>
        </div>

        <c:if test="${not empty param.success}">
            <div class="alert alert-success"><i class="fas fa-check-circle"></i>${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i>${param.error}</div>
        </c:if>

        <div class="search-bar">
            <form action="${pageContext.request.contextPath}/admin/car" method="get" class="search-form">
                <input type="hidden" name="action" value="filter">
                <select name="status" style="min-width: 150px;">
                    <option value="">全部状态</option>
                    <option value="available" ${filterStatus == 'available' ? 'selected' : ''}>可用</option>
                    <option value="rented" ${filterStatus == 'rented' ? 'selected' : ''}>已租出</option>
                    <option value="maintenance" ${filterStatus == 'maintenance' ? 'selected' : ''}>维护中</option>
                </select>
                <input type="text" name="keyword" class="search-input" style="flex: 1; min-width: 200px;" placeholder="搜索品牌、型号、车牌号..." value="${keyword}">
                <button type="submit" class="btn"><i class="fas fa-search"></i>搜索</button>
                <a href="${pageContext.request.contextPath}/admin/car?action=list" class="btn btn-secondary"><i class="fas fa-redo"></i>重置</a>
            </form>
        </div>

        <div class="content-card">
            <div class="table-wrapper">
                <c:choose>
                    <c:when test="${not empty carList}">
                        <table>
                            <thead>
                                <tr><th>ID</th><th>车牌号</th><th>品牌</th><th>型号</th><th>类型</th><th>颜色</th><th>日租金</th><th>状态</th><th>操作</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach var="car" items="${carList}">
                                    <tr>
                                        <td>${car.carId}</td>
                                        <td>${car.carNumber}</td>
                                        <td>${car.brand}</td>
                                        <td>${car.model}</td>
                                        <td>${car.type}</td>
                                        <td>${car.color}</td>
                                        <td>¥<fmt:formatNumber value="${car.pricePerDay}" pattern="#,##0.00"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${car.status == 'available'}"><span class="badge badge-available">可用</span></c:when>
                                                <c:when test="${car.status == 'rented'}"><span class="badge badge-rented">已租出</span></c:when>
                                                <c:otherwise><span class="badge badge-maintenance">维护中</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="action-buttons">
                                                <a href="${pageContext.request.contextPath}/admin/car?action=edit&id=${car.carId}" class="btn btn-sm"><i class="fas fa-edit"></i>编辑</a>
                                                <a href="javascript:void(0);" class="btn btn-sm btn-danger delete-btn" data-car-id="${car.carId}" data-car-number="${car.carNumber}"><i class="fas fa-trash"></i>删除</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state"><i class="fas fa-inbox"></i><p>暂无车辆数据</p></div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const deleteButtons = document.querySelectorAll('.delete-btn');
            deleteButtons.forEach(function(btn) {
                btn.addEventListener('click', function() {
                    const carId = this.getAttribute('data-car-id');
                    const carNumber = this.getAttribute('data-car-number');
                    if (confirm('确定要删除车辆 "' + carNumber + '" 吗？此操作不可恢复！')) {
                        window.location.href = '${pageContext.request.contextPath}/admin/car?action=delete&id=' + carId;
                    }
                });
            });
        });
    </script>
</body>
</html>
