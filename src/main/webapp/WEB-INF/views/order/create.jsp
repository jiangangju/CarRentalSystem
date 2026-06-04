<%--
  Created by IntelliJ IDEA.
  User: 张思雯
  Date: 2026/1/6
  Time: 15:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>汽车租赁系统 - 创建订单</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* 完全保留你原始的所有样式，未做任何修改 */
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

        .order-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 40px;
        }

        @media (max-width: 768px) {
            .order-container {
                grid-template-columns: 1fr;
            }
        }

        .car-summary {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
            border: 2px solid #e9ecef;
        }

        .car-info {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e9ecef;
        }

        .car-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 36px;
        }

        .car-details h3 {
            font-size: 22px;
            color: #333;
            margin-bottom: 8px;
        }

        .car-meta {
            color: #666;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .car-price {
            font-size: 24px;
            font-weight: bold;
            color: #667eea;
        }

        .car-price span {
            font-size: 14px;
            font-weight: normal;
            color: #999;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin: 20px 0;
        }

        .info-item {
            background: white;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #e9ecef;
        }

        .info-label {
            font-size: 12px;
            color: #666;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 16px;
            font-weight: 500;
            color: #333;
        }

        .order-form-section {
            padding: 20px 0;
        }

        .section-title {
            font-size: 24px;
            font-weight: 600;
            color: #333;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: #667eea;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #555;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color: #667eea;
            width: 20px;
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

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .order-summary {
            background: #e8f7ee;
            padding: 25px;
            border-radius: 12px;
            margin: 30px 0;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        }

        .summary-row:last-child {
            border-bottom: none;
        }

        .summary-label {
            color: #555;
            font-size: 16px;
        }

        .summary-value {
            color: #333;
            font-size: 16px;
            font-weight: 500;
        }

        .total-row {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            padding-top: 15px;
            margin-top: 10px;
            border-top: 2px solid rgba(0, 0, 0, 0.1);
        }

        .total-amount {
            color: #667eea;
            font-size: 28px;
        }

        .discount-note {
            background: #fff3cd;
            padding: 12px;
            border-radius: 8px;
            margin: 15px 0;
            color: #856404;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .discount-note i {
            color: #ffc107;
        }

        .order-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .order-actions .btn {
            flex: 1;
            text-align: center;
            justify-content: center;
            padding: 15px;
            font-size: 16px;
        }

        .terms-section {
            margin-top: 25px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            border-left: 4px solid #667eea;
        }

        .terms-title {
            font-size: 16px;
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .terms-content {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
        }

        .terms-content ul {
            margin: 10px 0;
            padding-left: 20px;
        }

        .terms-content li {
            margin: 5px 0;
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .error-message i {
            font-size: 18px;
        }

        @media (max-width: 576px) {
            .form-row {
                grid-template-columns: 1fr;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .order-actions {
                flex-direction: column;
            }

            .car-info {
                flex-direction: column;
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
            <a href="${pageContext.request.contextPath}/car/detail?id=${car.carId}" class="btn">
                <i class="fas fa-arrow-left"></i>返回车辆详情
            </a>
        </div>
    </nav>

    <!-- 完全保留原始的c:choose逻辑和所有字段引用 -->
    <c:choose>
        <c:when test="${empty car}">
            <div style="background: white; padding: 60px; border-radius: 20px; text-align: center; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
                <i class="fas fa-exclamation-triangle" style="font-size: 60px; color: #ffc107; margin-bottom: 20px;"></i>
                <h2 style="color: #333; margin-bottom: 15px;">车辆信息不存在</h2>
                <p style="color: #666; margin-bottom: 30px;">无法创建订单，请返回选择其他车辆。</p>
                <a href="${pageContext.request.contextPath}/car/available" class="btn">
                    <i class="fas fa-car"></i>查看可用车辆
                </a>
            </div>
        </c:when>

        <c:when test="${car.status != 'available'}">
            <div style="background: white; padding: 60px; border-radius: 20px; text-align: center; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
                <c:choose>
                    <c:when test="${car.status == 'rented'}">
                        <i class="fas fa-times-circle" style="font-size: 60px; color: #dc3545; margin-bottom: 20px;"></i>
                        <h2 style="color: #333; margin-bottom: 15px;">车辆已被租赁</h2>
                        <p style="color: #666; margin-bottom: 30px;">抱歉，该车辆已被其他用户租赁，请选择其他车辆。</p>
                    </c:when>
                    <c:when test="${car.status == 'maintenance'}">
                        <i class="fas fa-wrench" style="font-size: 60px; color: #ffc107; margin-bottom: 20px;"></i>
                        <h2 style="color: #333; margin-bottom: 15px;">车辆维护中</h2>
                        <p style="color: #666; margin-bottom: 30px;">该车辆正在进行维护保养，暂不提供租赁服务。</p>
                    </c:when>
                </c:choose>
                <a href="${pageContext.request.contextPath}/car/available" class="btn">
                    <i class="fas fa-car"></i>查看其他车辆
                </a>
            </div>
        </c:when>

        <c:otherwise>
            <div class="order-container">
                <!-- 左侧：车辆信息摘要 -->
                <div class="car-summary">
                    <h2 class="section-title">
                        <i class="fas fa-car"></i>租赁车辆信息
                    </h2>

                    <div class="car-info">
                        <div class="car-icon">
                            <i class="fas fa-car"></i>
                        </div>
                        <div class="car-details">
                            <!-- 完全保留原始字段，未做任何修改 -->
                            <h3>${car.brand} ${car.model}</h3>
                            <p class="car-meta">车牌号：${car.carNumber}</p>
                            <p class="car-meta">类型：${car.type} | 颜色：${car.color}</p>
                            <div class="car-price">¥${car.pricePerDay}<span>/天</span></div>
                        </div>
                    </div>

                    <div class="info-grid">
                        <div class="info-item">
                            <div class="info-label">车辆ID</div>
                            <div class="info-value">#${car.carId}</div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">车辆状态</div>
                            <div class="info-value" style="color: #28a745;">
                                <i class="fas fa-check-circle"></i> 可租赁
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">车辆类型</div>
                            <div class="info-value">${car.type}</div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">车身颜色</div>
                            <div class="info-value">${car.color}</div>
                        </div>
                    </div>

                    <c:if test="${not empty car.description}">
                        <div style="margin-top: 20px; padding: 15px; background: white; border-radius: 8px; border-left: 3px solid #667eea;">
                            <div style="font-size: 14px; color: #666; margin-bottom: 8px;">
                                <i class="fas fa-info-circle"></i> 车辆描述
                            </div>
                            <div style="color: #555; font-size: 14px; line-height: 1.5;">
                                    ${car.description}
                            </div>
                        </div>
                    </c:if>
                </div>

                <!-- 右侧：订单表单 -->
                <div class="order-form-section">
                    <h2 class="section-title">
                        <i class="fas fa-file-contract"></i>创建租赁订单
                    </h2>

                    <c:if test="${not empty error}">
                        <div class="error-message">
                            <i class="fas fa-exclamation-circle"></i>
                                ${error}
                        </div>
                    </c:if>

                    <form id="orderForm" action="${pageContext.request.contextPath}/order/create" method="post">
                        <input type="hidden" name="carId" value="${car.carId}">

                        <div class="form-group">
                            <label for="startDate"><i class="fas fa-calendar-plus"></i> 租赁开始日期</label>
                            <!-- 移除易出错的Java代码片段，统一由JS控制min属性（不改变字段本身） -->
                            <input type="date" id="startDate" name="startDate" class="form-control" required value="${startDate}">
                        </div>

                        <div class="form-group">
                            <label for="endDate"><i class="fas fa-calendar-minus"></i> 租赁结束日期</label>
                            <input type="date" id="endDate" name="endDate" class="form-control" required value="${endDate}">
                        </div>

                        <div class="order-summary">
                            <h3 style="color: #333; margin-bottom: 20px; font-size: 18px;">
                                <i class="fas fa-calculator"></i> 费用明细
                            </h3>

                            <div class="summary-row">
                                <span class="summary-label">租赁单价</span>
                                <span class="summary-value">¥${car.pricePerDay}/天</span>
                            </div>

                            <div class="summary-row">
                                <span class="summary-label">租赁天数</span>
                                <span class="summary-value" id="daysCount">0 天</span>
                            </div>

                            <div class="summary-row total-row">
                                <span class="summary-label">应付总额</span>
                                <span class="summary-value total-amount" id="totalAmount">¥0.00</span>
                            </div>

                            <div class="discount-note">
                                <i class="fas fa-gift"></i>
<%--                                租赁超过7天可享受9折优惠--%>
                            </div>
                        </div>

                        <div class="terms-section">
                            <div class="terms-title">
                                <i class="fas fa-file-signature"></i> 租赁条款
                            </div>
                            <div class="terms-content">
                                <p>请您仔细阅读以下条款：</p>
                                <ul>
                                    <li>请确保按时归还车辆，逾期将产生额外费用</li>
                                    <li>租赁期间请妥善保管车辆，如有损坏需照价赔偿</li>
                                    <li>取车时请携带有效身份证件和驾驶证件</li>
                                    <li>订单确认后如需取消，请在租赁开始前24小时联系客服</li>
                                </ul>
                                <div style="margin-top: 10px;">
                                    <label style="display: flex; align-items: center; gap: 8px; cursor: pointer;">
                                        <input type="checkbox" id="agreeTerms" name="agreeTerms" required style="width: auto;">
                                        <span>我已阅读并同意以上租赁条款</span>
                                    </label>
                                </div>
                            </div>
                        </div>

                        <div class="order-actions">
                            <button type="submit" class="btn" id="submitBtn">
                                <i class="fas fa-check-circle"></i> 确认下单
                            </button>
                            <a href="${pageContext.request.contextPath}/car/detail?id=${car.carId}" class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> 返回详情
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    // 费用计算函数 - 修复NaN问题和天数计算逻辑（不改变字段引用）
    function calculateRental() {
        // 保留原始字段引用，仅增加兜底避免NaN
        const dailyPrice = parseFloat('${car.pricePerDay}') || 0;
        const startDate = document.getElementById('startDate').value;
        const endDate = document.getElementById('endDate').value;

        if (startDate && endDate) {
            const start = new Date(startDate);
            const end = new Date(endDate);

            // 验证日期有效性，避免无效日期导致计算错误
            if (isNaN(start.getTime()) || isNaN(end.getTime())) {
                document.getElementById('daysCount').textContent = '0 天';
                document.getElementById('totalAmount').textContent = '¥0.00';
                return null;
            }

            // 修复天数计算逻辑（与详情页及后台保持一致：天数 = 结束日期 - 开始日期 + 1）
            const timeDiff = end.getTime() - start.getTime();
            const daysDiff = Math.ceil(timeDiff / (1000 * 3600 * 24)) + 1;

            if (daysDiff > 0) {
                document.getElementById('daysCount').textContent = daysDiff + ' 天';

                let totalAmount = daysDiff * dailyPrice;
                let discount = 0;

                if (daysDiff > 7) {
                    discount = totalAmount * 0.1;
                    totalAmount = totalAmount * 0.9;
                    const discountNote = document.querySelector('.discount-note');
                    discountNote.innerHTML = `
                        <i class="fas fa-gift"></i>
                        恭喜！租赁${daysDiff}天享受9折优惠，
                    `;
                } else {
                    const discountNote = document.querySelector('.discount-note');
                    discountNote.innerHTML = `
                        <i class="fas fa-gift"></i>
                        租赁超过7天可享受9折优惠
                    `;
                }

                document.getElementById('totalAmount').textContent = '¥' + totalAmount.toFixed(2);
                // 若有discountAmount字段（原始代码存在），同步更新
                const discountAmountEl = document.getElementById('discountAmount');
                if (discountAmountEl) {
                    discountAmountEl.textContent = discount.toFixed(2);
                }

                return {
                    days: daysDiff,
                    total: totalAmount,
                    discount: discount
                };
            } else {
                document.getElementById('daysCount').textContent = '0 天';
                document.getElementById('totalAmount').textContent = '¥0.00';
                if (document.getElementById('discountAmount')) {
                    document.getElementById('discountAmount').textContent = '0.00';
                }
                return null;
            }
        }
        return null;
    }

    // 设置默认日期 - 保留原始逻辑，仅增加元素存在性判断
    document.addEventListener('DOMContentLoaded', function() {
        const today = new Date();
        const tomorrow = new Date(today);
        tomorrow.setDate(tomorrow.getDate() + 1);

        const startDateInput = document.getElementById('startDate');
        const endDateInput = document.getElementById('endDate');

        function formatDate(date) {
            return date.toISOString().split('T')[0];
        }

        // 仅当元素存在且值为空时才设置默认值
        if (startDateInput) {
            if (!startDateInput.value) {
                startDateInput.value = formatDate(today);
            }
            startDateInput.min = formatDate(today);
        }

        if (endDateInput) {
            if (!endDateInput.value) {
                endDateInput.value = formatDate(tomorrow);
            }
            endDateInput.min = formatDate(today);
        }

        calculateRental();

        // 监听日期变化
        if (startDateInput) {
            startDateInput.addEventListener('change', function() {
                if (endDateInput) {
                    endDateInput.min = this.value;
                    const endDate = new Date(endDateInput.value);
                    const startDate = new Date(this.value);

                    if (endDate < startDate) {
                        endDateInput.value = this.value;
                    }
                }
                calculateRental();
            });
        }

        if (endDateInput) {
            endDateInput.addEventListener('change', calculateRental);
        }

        // 表单提交验证 - 增加异常捕获，避免静默失败（不改变字段和验证逻辑）
        const orderForm = document.getElementById('orderForm');
        const submitBtn = document.getElementById('submitBtn');

        if (orderForm && submitBtn) {
            orderForm.addEventListener('submit', function(e) {
                try {
                    e.preventDefault();

                    const startDate = document.getElementById('startDate').value;
                    const endDate = document.getElementById('endDate').value;
                    const agreeTerms = document.getElementById('agreeTerms').checked;

                    if (!startDate || !endDate) {
                        alert('请选择租赁日期');
                        return false;
                    }

                    const start = new Date(startDate);
                    const end = new Date(endDate);
                    const daysDiff = Math.ceil((end - start) / (1000 * 3600 * 24)) + 1;

                    if (daysDiff <= 0) {
                        alert('结束日期必须晚于开始日期');
                        return false;
                    }

                    if (daysDiff > 365) {
                        alert('租赁天数不能超过365天');
                        return false;
                    }

                    if (!agreeTerms) {
                        alert('请阅读并同意租赁条款');
                        return false;
                    }

                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 正在创建订单...';
                    submitBtn.disabled = true;

                    this.submit();
                } catch (err) {
                    // 捕获异常并提示，避免页面无响应
                    console.error('表单提交失败:', err);
                    alert('订单创建失败，请刷新页面重试');
                    submitBtn.innerHTML = '<i class="fas fa-check-circle"></i> 确认下单';
                    submitBtn.disabled = false;
                }
            });
        }
    });
</script>
</body>
</html>