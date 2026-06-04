<%--
  Created by IntelliJ IDEA.
  User: 张思雯
  Date: 2026/1/6
  Time: 11:28
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>汽车租赁系统 - 可用车辆</title>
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

    .cars-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
      gap: 30px;
    }

    .car-card {
      background: white;
      border-radius: 15px;
      overflow: hidden;
      box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
      transition: all 0.3s ease;
    }

    .car-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
    }

    .car-image {
      height: 200px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 48px;
    }

    .car-info {
      padding: 25px;
    }

    .car-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 15px;
    }

    .car-title h3 {
      font-size: 22px;
      color: #333;
      margin-bottom: 5px;
    }

    .car-number {
      color: #666;
      font-size: 14px;
    }

    .price {
      font-size: 24px;
      font-weight: bold;
      color: #667eea;
    }

    .price span {
      font-size: 14px;
      font-weight: normal;
      color: #999;
    }

    .car-details {
      display: flex;
      flex-wrap: wrap;
      gap: 15px;
      margin: 15px 0;
      padding: 15px 0;
      border-top: 1px solid #eee;
      border-bottom: 1px solid #eee;
    }

    .detail-item {
      display: flex;
      align-items: center;
      gap: 8px;
      color: #666;
    }

    .detail-item i {
      color: #667eea;
      width: 20px;
    }

    .status {
      display: inline-block;
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 500;
      margin-bottom: 15px;
    }

    .status.available {
      background: #e8f7ee;
      color: #0a5;
    }

    .car-description {
      color: #666;
      line-height: 1.6;
      margin-bottom: 20px;
      display: -webkit-box;
      -webkit-line-clamp: 3;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .car-actions {
      display: flex;
      gap: 10px;
    }

    .btn-outline {
      flex: 1;
      background: white;
      color: #667eea;
      border: 2px solid #667eea;
      padding: 10px;
      border-radius: 8px;
      text-decoration: none;
      text-align: center;
      font-weight: 500;
      transition: all 0.3s ease;
    }

    .btn-outline:hover {
      background: #667eea;
      color: white;
    }

    .no-cars {
      grid-column: 1 / -1;
      text-align: center;
      padding: 60px 20px;
      color: #666;
    }

    .no-cars i {
      font-size: 60px;
      color: #ddd;
      margin-bottom: 20px;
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

      .cars-grid {
        grid-template-columns: 1fr;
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
      <c:if test="${not empty sessionScope.user}">
        <div style="display: flex; align-items: center; gap: 10px; color: #555;">
          <i class="fas fa-user"></i>
          <span>${sessionScope.user.username}</span>
        </div>
        <a href="${pageContext.request.contextPath}/order/my">
          <i class="fas fa-clipboard-list"></i>我的订单
        </a>
        <a href="${pageContext.request.contextPath}/logout">
          <i class="fas fa-sign-out-alt"></i>退出
        </a>
      </c:if>
      <a href="${pageContext.request.contextPath}/" class="btn">
        <i class="fas fa-home"></i>返回首页
      </a>
    </div>
  </nav>

  <div class="header">
    <h1>
      <i class="fas fa-car"></i>
      可用车辆
    </h1>
    <c:if test="${sessionScope.user.role == 'admin'}">
      <a href="${pageContext.request.contextPath}/car/list" class="btn">
        <i class="fas fa-cog"></i>管理所有车辆
      </a>
    </c:if>
  </div>

  <c:choose>
    <c:when test="${not empty carList and fn:length(carList) > 0}">
      <div class="cars-grid">
        <c:forEach var="car" items="${carList}">
          <div class="car-card">
            <div class="car-image">
              <i class="fas fa-car"></i>
            </div>
            <div class="car-info">
              <div class="car-header">
                <div class="car-title">
                  <h3>${car.brand} ${car.model}</h3>
                  <div class="car-number">车牌号: ${car.carNumber}</div>
                </div>
                <div class="price">
                  ¥${car.pricePerDay}<span>/天</span>
                </div>
              </div>

              <div class="status available">
                <i class="fas fa-check-circle"></i> 可租赁
              </div>

              <div class="car-details">
                <div class="detail-item">
                  <i class="fas fa-tag"></i>
                  <span>${car.type}</span>
                </div>
                <div class="detail-item">
                  <i class="fas fa-palette"></i>
                  <span>${car.color}</span>
                </div>
                <div class="detail-item">
                  <i class="fas fa-calendar-alt"></i>
                  <span><fmt:formatDate value="${car.createTime}" pattern="yyyy-MM-dd" /></span>
                </div>
              </div>

              <p class="car-description">${car.description}</p>

              <div class="car-actions">
                <a href="${pageContext.request.contextPath}/car/detail?id=${car.carId}"
                   class="btn-outline">
                  <i class="fas fa-info-circle"></i> 查看详情
                </a>
                <c:if test="${not empty sessionScope.user}">
                  <a href="${pageContext.request.contextPath}/order/create?carId=${car.carId}"
                     class="btn-outline" style="background: #667eea; color: white;">
                    <i class="fas fa-shopping-cart"></i> 立即租赁
                  </a>
                </c:if>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div class="no-cars">
        <i class="fas fa-car"></i>
        <h3>暂无可用车辆</h3>
        <p>当前没有可租赁的车辆，请稍后再试</p>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<script>
  // 添加卡片悬停效果
  document.addEventListener('DOMContentLoaded', function() {
    const carCards = document.querySelectorAll('.car-card');

    carCards.forEach(card => {
      card.addEventListener('mouseenter', () => {
        card.style.transform = 'translateY(-10px)';
      });

      card.addEventListener('mouseleave', () => {
        card.style.transform = 'translateY(0)';
      });
    });
  });
</script>
</body>
</html>
