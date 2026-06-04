<%--
  Created by IntelliJ IDEA.
  User: 张思雯
  Date: 2026/1/6
  Time: 15:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>汽车租赁系统 - ${car.brand} ${car.model} 详情</title>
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
            line-height: 1.6;
        }

        .container {
            max-width: 1000px;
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

        .btn-secondary {
            background: #6c757d;
        }

        .btn-secondary:hover {
            background: #5a6268;
            box-shadow: 0 5px 15px rgba(108, 117, 125, 0.4);
        }

        .car-detail-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        @media (max-width: 768px) {
            .car-detail-container {
                grid-template-columns: 1fr;
            }
        }

        .car-image-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            position: relative;
        }

        .car-image {
            width: 100%;
            max-width: 400px;
            height: auto;
            color: white;
            text-align: center;
        }

        .car-image i {
            font-size: 200px;
        }

        .car-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.9);
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            color: #667eea;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .car-info-section {
            padding: 40px;
        }

        .car-header {
            margin-bottom: 30px;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 20px;
        }

        .car-title {
            font-size: 32px;
            color: #333;
            margin-bottom: 10px;
        }

        .car-subtitle {
            color: #666;
            font-size: 18px;
            margin-bottom: 15px;
        }

        .car-price {
            font-size: 36px;
            font-weight: bold;
            color: #667eea;
        }

        .car-price span {
            font-size: 18px;
            font-weight: normal;
            color: #999;
        }

        .status-badge {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            margin-top: 10px;
        }

        .status-available {
            background: #e8f7ee;
            color: #0a5;
        }

        .status-rented {
            background: #ffeeba;
            color: #856404;
        }

        .status-maintenance {
            background: #f8d7da;
            color: #721c24;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin: 30px 0;
        }

        .info-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .info-item:hover {
            background: #e9ecef;
            transform: translateY(-3px);
        }

        .info-label {
            font-size: 14px;
            color: #666;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .info-label i {
            color: #667eea;
            width: 20px;
        }

        .info-value {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .description-section {
            margin: 30px 0;
            padding: 25px;
            background: #f8f9fa;
            border-radius: 15px;
            border-left: 4px solid #667eea;
        }

        .section-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .description-content {
            color: #555;
            line-height: 1.8;
            font-size: 16px;
        }

        .car-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 2px solid #f0f0f0;
        }

        .car-actions .btn {
            flex: 1;
            text-align: center;
            justify-content: center;
        }

        .rental-form {
            margin-top: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 15px;
            border: 2px solid #e9ecef;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #555;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .calculation-section {
            background: #e8f7ee;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }

        .calculation-row {
            display: flex;
            justify-content: space-between;
            margin: 10px 0;
            padding: 10px 0;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        }

        .total-row {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            border-bottom: none;
            border-top: 2px solid rgba(0, 0, 0, 0.1);
            padding-top: 15px;
            margin-top: 15px;
        }

        .total-amount {
            color: #667eea;
        }

        @media (max-width: 576px) {
            .info-grid {
                grid-template-columns: 1fr;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .car-actions {
                flex-direction: column;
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
                <a href="${pageContext.request.contextPath}/car/available">
                    <i class="fas fa-car"></i>浏览车辆
                </a>
                <a href="${pageContext.request.contextPath}/order/my">
                    <i class="fas fa-clipboard-list"></i>我的订单
                </a>
                <a href="${pageContext.request.contextPath}/logout">
                    <i class="fas fa-sign-out-alt"></i>退出
                </a>
            </c:if>
            <a href="${pageContext.request.contextPath}/car/available" class="btn">
                <i class="fas fa-arrow-left"></i>返回车辆列表
            </a>
        </div>
    </nav>

    <c:choose>
        <c:when test="${empty car}">
            <div style="background: white; padding: 60px; border-radius: 20px; text-align: center;">
                <i class="fas fa-exclamation-triangle" style="font-size: 60px; color: #ffc107; margin-bottom: 20px;"></i>
                <h2 style="color: #333; margin-bottom: 15px;">车辆信息不存在</h2>
                <p style="color: #666; margin-bottom: 30px;">抱歉，您查看的车辆不存在或已被删除。</p>
                <a href="${pageContext.request.contextPath}/car/available" class="btn">
                    <i class="fas fa-car"></i>查看其他可用车辆
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="car-detail-container">
                <div class="car-image-section">
                    <div class="car-image">
                        <i class="fas fa-car"></i>
                    </div>
                    <div class="car-badge">
                        <i class="fas fa-tag"></i>
                            ${car.type}
                    </div>
                </div>

                <div class="car-info-section">
                    <div class="car-header">
                        <h1 class="car-title">${car.brand} ${car.model}</h1>
                        <p class="car-subtitle">车牌号：${car.carNumber}</p>
                        <div class="car-price">¥${car.pricePerDay}<span>/天</span></div>

                        <div class="status-badge
                            <c:choose>
                                <c:when test="${car.status == 'available'}">status-available</c:when>
                                <c:when test="${car.status == 'rented'}">status-rented</c:when>
                                <c:when test="${car.status == 'maintenance'}">status-maintenance</c:when>
                            </c:choose>
                        ">
                            <c:choose>
                                <c:when test="${car.status == 'available'}">
                                    <i class="fas fa-check-circle"></i> 可租赁
                                </c:when>
                                <c:when test="${car.status == 'rented'}">
                                    <i class="fas fa-clock"></i> 已租赁
                                </c:when>
                                <c:when test="${car.status == 'maintenance'}">
                                    <i class="fas fa-wrench"></i> 维护中
                                </c:when>
                            </c:choose>
                        </div>
                    </div>

                    <div class="info-grid">
                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-industry"></i>品牌
                            </div>
                            <div class="info-value">${car.brand}</div>
                        </div>

                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-car"></i>型号
                            </div>
                            <div class="info-value">${car.model}</div>
                        </div>

                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-tag"></i>类型
                            </div>
                            <div class="info-value">${car.type}</div>
                        </div>

                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-palette"></i>颜色
                            </div>
                            <div class="info-value">${car.color}</div>
                        </div>

                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-calendar-alt"></i>添加时间
                            </div>
                            <div class="info-value">
                                <c:if test="${not empty car.createTime}">
                                    <fmt:formatDate value="${car.createTime}" pattern="yyyy年MM月dd日" />
                                </c:if>
                                <c:if test="${empty car.createTime}">
                                    -
                                </c:if>
                            </div>
                        </div>

                        <div class="info-item">
                            <div class="info-label">
                                <i class="fas fa-id-card"></i>车辆ID
                            </div>
                            <div class="info-value">#${car.carId}</div>
                        </div>
                    </div>

                    <div class="description-section">
                        <h3 class="section-title">
                            <i class="fas fa-file-alt"></i>车辆描述
                        </h3>
                        <div class="description-content">
                            <c:choose>
                                <c:when test="${not empty car.description}">
                                    ${car.description}
                                </c:when>
                                <c:otherwise>
                                    暂无详细描述信息。
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <c:if test="${car.status == 'available' and not empty sessionScope.user}">
                        <div class="rental-form">
                            <h3 class="section-title">
                                <i class="fas fa-shopping-cart"></i>立即租赁
                            </h3>

                            <form id="rentalForm" action="${pageContext.request.contextPath}/order/create" method="get">
                                <input type="hidden" name="carId" value="${car.carId}">

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="startDate"><i class="fas fa-calendar-plus"></i> 开始日期</label>
                                        <input type="date" id="startDate" name="startDate" class="form-control" required
                                               min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                                    </div>

                                    <div class="form-group">
                                        <label for="endDate"><i class="fas fa-calendar-minus"></i> 结束日期</label>
                                        <input type="date" id="endDate" name="endDate" class="form-control" required>
                                    </div>
                                </div>

                                <div class="calculation-section">
                                    <div class="calculation-row">
                                        <span>租赁单价：</span>
                                        <span>¥${car.pricePerDay}/天</span>
                                    </div>
                                    <div class="calculation-row">
                                        <span>租赁天数：</span>
                                        <span id="daysCount">0 天</span>
                                    </div>
                                    <div class="calculation-row total-row">
                                        <span>预估总价：</span>
                                        <span class="total-amount" id="totalAmount">¥0.00</span>
                                    </div>
                                </div>

                                <div class="car-actions">
                                    <button type="submit" class="btn">
                                        <i class="fas fa-check-circle"></i> 确认租赁
                                    </button>
                                    <a href="${pageContext.request.contextPath}/car/available" class="btn btn-secondary">
                                        <i class="fas fa-arrow-left"></i> 返回列表
                                    </a>
                                </div>
                            </form>
                        </div>
                    </c:if>

                    <c:if test="${car.status != 'available' and not empty sessionScope.user}">
                        <div style="background: #fff3cd; padding: 20px; border-radius: 10px; margin-top: 20px;">
                            <h4 style="color: #856404; margin-bottom: 10px;">
                                <i class="fas fa-info-circle"></i> 车辆暂时无法租赁
                            </h4>
                            <p style="color: #856404;">
                                <c:choose>
                                    <c:when test="${car.status == 'rented'}">
                                        该车辆已被其他用户租赁，请选择其他车辆或稍后再试。
                                    </c:when>
                                    <c:when test="${car.status == 'maintenance'}">
                                        该车辆正在进行维护保养，暂不提供租赁服务。
                                    </c:when>
                                </c:choose>
                            </p>
                        </div>
                    </c:if>

                    <c:if test="${empty sessionScope.user}">
                        <div style="background: #d1ecf1; padding: 20px; border-radius: 10px; margin-top: 20px;">
                            <h4 style="color: #0c5460; margin-bottom: 10px;">
                                <i class="fas fa-sign-in-alt"></i> 请先登录
                            </h4>
                            <p style="color: #0c5460; margin-bottom: 15px;">
                                登录后即可租赁此车辆。
                            </p>
                            <a href="${pageContext.request.contextPath}/login" class="btn" style="background: #0c5460;">
                                <i class="fas fa-sign-in-alt"></i> 立即登录
                            </a>
                        </div>
                    </c:if>

                    <c:if test="${not empty sessionScope.user and sessionScope.user.role == 'admin'}">
                        <div class="car-actions" style="margin-top: 20px; justify-content: flex-end;">
                            <a href="${pageContext.request.contextPath}/car/edit?id=${car.carId}" class="btn" style="background: #28a745;">
                                <i class="fas fa-edit"></i> 编辑车辆
                            </a>
                            <a href="${pageContext.request.contextPath}/car/list" class="btn btn-secondary">
                                <i class="fas fa-cog"></i> 车辆管理
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    // 费用计算
    function calculateRental() {
        const startDate = document.getElementById('startDate').value;
        const endDate = document.getElementById('endDate').value;
        const dailyPrice = parseFloat('${car.pricePerDay}');

        if (startDate && endDate) {
            const start = new Date(startDate);
            const end = new Date(endDate);

            // 计算天数差
            const timeDiff = end.getTime() - start.getTime();
            const daysDiff = Math.ceil(timeDiff / (1000 * 3600 * 24)) + 1;

            if (daysDiff > 0) {
                document.getElementById('daysCount').textContent = daysDiff + ' 天';
                const totalAmount = daysDiff * dailyPrice;
                document.getElementById('totalAmount').textContent = '¥' + totalAmount.toFixed(2);
            } else {
                document.getElementById('daysCount').textContent = '日期无效';
                document.getElementById('totalAmount').textContent = '¥0.00';
            }
        }
    }

    // 设置默认日期
    const today = new Date().toISOString().split('T')[0];
    const tomorrow = new Date();
    tomorrow.setDate(tomorrow.getDate() + 1);
    const tomorrowStr = tomorrow.toISOString().split('T')[0];

    document.addEventListener('DOMContentLoaded', function() {
        const startDateInput = document.getElementById('startDate');
        const endDateInput = document.getElementById('endDate');

        if (startDateInput) {
            startDateInput.value = today;
            startDateInput.min = today;
        }

        if (endDateInput) {
            endDateInput.value = tomorrowStr;
            endDateInput.min = today;
        }

        // 计算初始费用
        calculateRental();

        // 监听日期变化
        if (startDateInput) {
            startDateInput.addEventListener('change', function() {
                if (endDateInput) {
                    endDateInput.min = this.value;
                    if (new Date(endDateInput.value) < new Date(this.value)) {
                        endDateInput.value = this.value;
                    }
                }
                calculateRental();
            });
        }

        if (endDateInput) {
            endDateInput.addEventListener('change', calculateRental);
        }

        // 表单验证
        const rentalForm = document.getElementById('rentalForm');
        if (rentalForm) {
            rentalForm.addEventListener('submit', function(e) {
                const startDate = document.getElementById('startDate').value;
                const endDate = document.getElementById('endDate').value;

                if (!startDate || !endDate) {
                    e.preventDefault();
                    alert('请选择租赁日期');
                    return false;
                }

                const start = new Date(startDate);
                const end = new Date(endDate);
                const daysDiff = Math.ceil((end - start) / (1000 * 3600 * 24)) + 1;

                if (daysDiff <= 0) {
                    e.preventDefault();
                    alert('结束日期必须晚于开始日期');
                    return false;
                }

                if (daysDiff > 365) {
                    e.preventDefault();
                    alert('租赁天数不能超过365天');
                    return false;
                }

                return true;
            });
        }
    });
</script>
</body>
</html>
