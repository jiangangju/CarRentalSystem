<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 - 后台管理系统</title>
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
        .btn-danger { background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%); }
        .btn-sm { padding: 6px 12px; font-size: 14px; }
        .alert { padding: 15px 20px; border-radius: 8px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; background: rgba(255, 255, 255, 0.95); }
        .alert-success { border-left: 4px solid #38ef7d; color: #0a5; }
        .alert-danger { border-left: 4px solid #ee5a6f; color: #c00; }
        .filter-bar { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 20px; margin-bottom: 20px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1); }
        .filter-form { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
        select { padding: 12px 15px; border: 2px solid #e1e1e1; border-radius: 8px; font-size: 16px; }
        select:focus { outline: none; border-color: #667eea; }
        .content-card { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 20px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1); }
        .table-wrapper { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        thead { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        th { padding: 15px; text-align: left; font-weight: 600; white-space: nowrap; }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        tbody tr { transition: all 0.3s ease; }
        tbody tr:hover { background: #f8f9fa; }
        .badge { padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: 600; display: inline-block; color: white; }
        .badge-pending { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .badge-confirmed { background: linear-gradient(135deg, #30cfd0 0%, #330867 100%); }
        .badge-in_progress { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); }
        .badge-completed { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
        .badge-cancelled { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .action-buttons { display: flex; gap: 5px; flex-wrap: wrap; }
        .status-select { padding: 6px 10px; border: 2px solid #e1e1e1; border-radius: 6px; font-size: 13px; cursor: pointer; }
        .status-select:focus { outline: none; border-color: #667eea; }
        .empty-state { text-align: center; padding: 40px; color: #999; }
        .empty-state i { font-size: 48px; margin-bottom: 15px; color: #ddd; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-file-invoice"></i>订单管理</h1>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>返回首页</a>
        </div>

        <c:if test="${not empty param.success}">
            <div class="alert alert-success"><i class="fas fa-check-circle"></i>${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i>${param.error}</div>
        </c:if>

        <div class="filter-bar">
            <form action="${pageContext.request.contextPath}/admin/order" method="get" class="filter-form">
                <input type="hidden" name="action" value="filter">
                <select name="status" style="min-width: 150px;">
                    <option value="">全部状态</option>
                    <option value="pending" ${filterStatus == 'pending' ? 'selected' : ''}>待确认</option>
                    <option value="confirmed" ${filterStatus == 'confirmed' ? 'selected' : ''}>已确认</option>
                    <option value="in_progress" ${filterStatus == 'in_progress' ? 'selected' : ''}>进行中</option>
                    <option value="completed" ${filterStatus == 'completed' ? 'selected' : ''}>已完成</option>
                    <option value="cancelled" ${filterStatus == 'cancelled' ? 'selected' : ''}>已取消</option>
                </select>
                <button type="submit" class="btn"><i class="fas fa-filter"></i>筛选</button>
                <a href="${pageContext.request.contextPath}/admin/order?action=list" class="btn btn-secondary"><i class="fas fa-redo"></i>重置</a>
            </form>
        </div>

        <div class="content-card">
            <div class="table-wrapper">
                <c:choose>
                    <c:when test="${not empty orderList}">
                        <table>
                            <thead>
                                <tr><th>订单ID</th><th>用户</th><th>车辆信息</th><th>租期</th><th>天数</th><th>总金额</th><th>状态</th><th>创建时间</th><th>操作</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach var="order" items="${orderList}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.user.username}<br/><small style="color: #999;">${order.user.phone}</small></td>
                                        <td>${order.car.brand} ${order.car.model}<br/><small style="color: #999;">${order.car.carNumber}</small></td>
                                        <td><fmt:formatDate value="${order.startDate}" pattern="yyyy-MM-dd"/> ~ <fmt:formatDate value="${order.endDate}" pattern="yyyy-MM-dd"/></td>
                                        <td>${order.totalDays}天</td>
                                        <td style="font-weight: 600; color: #667eea;">¥<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.status == 'pending'}"><span class="badge badge-pending">待确认</span></c:when>
                                                <c:when test="${order.status == 'confirmed'}"><span class="badge badge-confirmed">已确认</span></c:when>
                                                <c:when test="${order.status == 'in_progress'}"><span class="badge badge-in_progress">进行中</span></c:when>
                                                <c:when test="${order.status == 'completed'}"><span class="badge badge-completed">已完成</span></c:when>
                                                <c:otherwise><span class="badge badge-cancelled">已取消</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                        <td>
                                            <div class="action-buttons">
                                                <form action="${pageContext.request.contextPath}/admin/order" method="post" style="display: inline;">
                                                    <input type="hidden" name="action" value="updateStatus">
                                                    <input type="hidden" name="orderId" value="${order.orderId}">
                                                    <select name="status" class="status-select" onchange="this.form.submit()">
                                                        <option value="pending" ${order.status == 'pending' ? 'selected' : ''}>待确认</option>
                                                        <option value="confirmed" ${order.status == 'confirmed' ? 'selected' : ''}>已确认</option>
                                                        <option value="in_progress" ${order.status == 'in_progress' ? 'selected' : ''}>进行中</option>
                                                        <option value="completed" ${order.status == 'completed' ? 'selected' : ''}>已完成</option>
                                                        <option value="cancelled" ${order.status == 'cancelled' ? 'selected' : ''}>已取消</option>
                                                    </select>
                                                </form>
                                                <a href="javascript:void(0);" class="btn btn-sm btn-danger delete-btn" data-order-id="${order.orderId}"><i class="fas fa-trash"></i>删除</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state"><i class="fas fa-inbox"></i><p>暂无订单数据</p></div>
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
                    const orderId = this.getAttribute('data-order-id');
                    if (confirm('确定要删除订单 #' + orderId + ' 吗？此操作不可恢复！')) {
                        window.location.href = '${pageContext.request.contextPath}/admin/order?action=delete&id=' + orderId;
                    }
                });
            });
        });
    </script>
</body>
</html>
