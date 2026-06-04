<%--
  Created by IntelliJ IDEA.
  User: 张思雯
  Date: 2026/1/6
  Time: 11:29
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>汽车租赁系统 - 我的订单</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: #f5f7fa;
      color: #333;
    }

    .container {
      max-width: 1200px;
      margin: 0 auto;
      padding: 20px;
    }

    .navbar {
      background: white;
      box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
      border-radius: 15px;
      padding: 15px 30px;
      margin-bottom: 30px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
      color: #667eea;
      text-decoration: none;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .logo i {
      font-size: 28px;
    }

    .nav-links {
      display: flex;
      gap: 20px;
      align-items: center;
    }

    .nav-links a {
      text-decoration: none;
      color: #555;
      padding: 8px 16px;
      border-radius: 8px;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .nav-links a:hover {
      background: #667eea;
      color: white;
    }

    .btn {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      border: none;
      padding: 10px 24px;
      border-radius: 8px;
      cursor: pointer;
      font-weight: 500;
      transition: all 0.3s ease;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }

    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
    }

    .header h1 {
      color: #333;
      font-size: 32px;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .header h1 i {
      color: #667eea;
    }

    .orders-table {
      background: white;
      border-radius: 15px;
      overflow: hidden;
      box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
    }

    .table-header {
      display: grid;
      grid-template-columns: 1fr 2fr 2fr 1fr 1fr 1fr 1fr;
      padding: 20px;
      background: #f8f9fa;
      border-bottom: 2px solid #eee;
      font-weight: 600;
      color: #555;
    }

    .table-row {
      display: grid;
      grid-template-columns: 1fr 2fr 2fr 1fr 1fr 1fr 1fr;
      padding: 20px;
      border-bottom: 1px solid #eee;
      align-items: center;
      transition: all 0.3s ease;
    }

    .table-row:hover {
      background: #f8f9fa;
    }

    .status {
      display: inline-block;
      padding: 6px 12px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 500;
    }

    .status-pending {
      background: #fff3cd;
      color: #856404;
    }

    .status-confirmed {
      background: #d1ecf1;
      color: #0c5460;
    }

    .status-in_progress {
      background: #d4edda;
      color: #155724;
    }

    .status-completed {
      background: #e8f7ee;
      color: #0a5;
    }

    .status-cancelled {
      background: #f8d7da;
      color: #721c24;
    }

    .actions {
      display: flex;
      gap: 10px;
    }

    .btn-small {
      padding: 6px 12px;
      border-radius: 6px;
      font-size: 12px;
      text-decoration: none;
      transition: all 0.3s ease;
    }

    .btn-view {
      background: #6c757d;
      color: white;
    }

    .btn-cancel {
      background: #dc3545;
      color: white;
    }

    .btn-view:hover {
      background: #5a6268;
    }

    .btn-cancel:hover {
      background: #c82333;
    }

    .no-orders {
      text-align: center;
      padding: 60px 20px;
      color: #666;
    }

    .no-orders i {
      font-size: 60px;
      color: #ddd;
      margin-bottom: 20px;
    }

    @media (max-width: 992px) {
      .table-header, .table-row {
        grid-template-columns: 1fr 1fr;
        gap: 10px;
      }

      .table-header > div:nth-child(n+4),
      .table-row > div:nth-child(n+4) {
        grid-column: 1 / -1;
      }
    }

    @media (max-width: 768px) {
      .navbar {
        flex-direction: column;
        gap: 15px;
      }

      .nav-links {
        flex-wrap: wrap;
        justify-content: center;
      }

      .header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <nav class="navbar">
    <a href="${pageContext.request.contextPath}/" class="logo">
      <i class="fas fa-car"></i>
      <span>汽车租赁系统</span>
    </a>

    <div class="nav-links">
      <div style="display: flex; align-items: center; gap: 10px; color: #555;">
        <i class="fas fa-user"></i>
        <span>${sessionScope.user.username}</span>
      </div>
      <a href="${pageContext.request.contextPath}/car/available">
        <i class="fas fa-car"></i>浏览车辆
      </a>
      <a href="${pageContext.request.contextPath}/logout">
        <i class="fas fa-sign-out-alt"></i>退出
      </a>
    </div>
  </nav>

  <div class="header">
    <h1>
      <i class="fas fa-clipboard-list"></i>
      我的订单
    </h1>
    <a href="${pageContext.request.contextPath}/car/available" class="btn">
      <i class="fas fa-plus-circle"></i>租赁新车
    </a>
  </div>

  <c:choose>
    <c:when test="${not empty orderList and fn:length(orderList) > 0}">
      <div class="orders-table">
        <div class="table-header">
          <div>订单号</div>
          <div>车辆信息</div>
          <div>租赁时间</div>
          <div>租赁天数</div>
          <div>订单金额</div>
          <div>订单状态</div>
          <div>操作</div>
        </div>

        <c:forEach var="order" items="${orderList}">
          <div class="table-row">
            <div>#${order.orderId}</div>
            <div>
              <strong>${order.car.brand} ${order.car.model}</strong>
              <div style="font-size: 12px; color: #666;">${order.car.carNumber}</div>
            </div>
            <div>
              <div><fmt:formatDate value="${order.startDate}" pattern="yyyy-MM-dd" /></div>
              <div style="font-size: 12px; color: #666;">至</div>
              <div><fmt:formatDate value="${order.endDate}" pattern="yyyy-MM-dd" /></div>
            </div>
            <div>${order.totalDays}天</div>
            <div>¥${order.totalAmount}</div>
            <div>
              <c:choose>
                <c:when test="${order.status == 'pending'}">
                  <span class="status status-pending">待确认</span>
                </c:when>
                <c:when test="${order.status == 'confirmed'}">
                  <span class="status status-confirmed">已确认</span>
                </c:when>
                <c:when test="${order.status == 'in_progress'}">
                  <span class="status status-in_progress">进行中</span>
                </c:when>
                <c:when test="${order.status == 'completed'}">
                  <span class="status status-completed">已完成</span>
                </c:when>
                <c:when test="${order.status == 'cancelled'}">
                  <span class="status status-cancelled">已取消</span>
                </c:when>
              </c:choose>
            </div>
            <div class="actions">
              <c:if test="${order.status == 'pending' or order.status == 'confirmed'}">
                <a href="${pageContext.request.contextPath}/order/cancel?id=${order.orderId}&carId=${order.carId}"
                   class="btn-small btn-cancel"
                   onclick="return confirm('确定要取消此订单吗？')">
                  <i class="fas fa-times"></i> 取消
                </a>
              </c:if>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div class="no-orders">
        <i class="fas fa-clipboard-list"></i>
        <h3>暂无订单</h3>
        <p>您还没有创建任何租赁订单</p>
        <a href="${pageContext.request.contextPath}/car/available" class="btn" style="margin-top: 20px;">
          <i class="fas fa-car"></i>去租赁车辆
        </a>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<script>
  // 确认取消订单
  const cancelLinks = document.querySelectorAll('.btn-cancel');
  cancelLinks.forEach(link => {
    link.addEventListener('click', function(e) {
      if (!confirm('确定要取消此订单吗？')) {
        e.preventDefault();
      }
    });
  });
</script>
</body>
</html>
