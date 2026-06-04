<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>添加车辆 - 后台管理系统</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; display: flex; align-items: center; justify-content: center; }
        .container { max-width: 700px; width: 100%; }
        .form-card { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 40px; box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1); }
        .form-header { text-align: center; margin-bottom: 30px; }
        .form-header h1 { color: #667eea; font-size: 28px; margin-bottom: 10px; display: flex; align-items: center; justify-content: center; gap: 10px; }
        .form-group { margin-bottom: 20px; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: 500; }
        .form-group label .required { color: #ee5a6f; }
        .form-control { width: 100%; padding: 12px 15px; border: 2px solid #e1e1e1; border-radius: 8px; font-size: 16px; transition: all 0.3s ease; }
        .form-control:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        textarea.form-control { resize: vertical; min-height: 100px; }
        select.form-control { cursor: pointer; }
        .alert { padding: 12px 16px; border-radius: 8px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }
        .alert-danger { background: #fee; border: 1px solid #fcc; color: #c00; }
        .form-actions { display: flex; gap: 10px; margin-top: 30px; }
        .btn { flex: 1; padding: 14px; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-flex; align-items: center; justify-content: center; gap: 8px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-secondary { background: #f8f9fa; color: #555; border: 2px solid #e1e1e1; }
        .btn-secondary:hover { background: #e9ecef; }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-card">
            <div class="form-header"><h1><i class="fas fa-car"></i>添加车辆</h1></div>
            <c:if test="${not empty error}"><div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i>${error}</div></c:if>
            <form action="${pageContext.request.contextPath}/admin/car" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-row">
                    <div class="form-group">
                        <label for="carNumber">车牌号 <span class="required">*</span></label>
                        <input type="text" id="carNumber" name="carNumber" class="form-control" placeholder="如：京A12345" required>
                    </div>
                    <div class="form-group">
                        <label for="brand">品牌 <span class="required">*</span></label>
                        <input type="text" id="brand" name="brand" class="form-control" placeholder="如：丰田" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="model">型号 <span class="required">*</span></label>
                        <input type="text" id="model" name="model" class="form-control" placeholder="如：卡罗拉" required>
                    </div>
                    <div class="form-group">
                        <label for="type">类型 <span class="required">*</span></label>
                        <select id="type" name="type" class="form-control" required>
                            <option value="轿车">轿车</option>
                            <option value="SUV">SUV</option>
                            <option value="MPV">MPV</option>
                            <option value="跑车">跑车</option>
                            <option value="其他">其他</option>
                        </select>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="color">颜色</label>
                        <input type="text" id="color" name="color" class="form-control" placeholder="如：白色">
                    </div>
                    <div class="form-group">
                        <label for="pricePerDay">日租金 <span class="required">*</span></label>
                        <input type="number" id="pricePerDay" name="pricePerDay" class="form-control" placeholder="单位：元" step="0.01" min="0" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="status">状态 <span class="required">*</span></label>
                    <select id="status" name="status" class="form-control" required>
                        <option value="available">可用</option>
                        <option value="rented">已租出</option>
                        <option value="maintenance">维护中</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="description">描述</label>
                    <textarea id="description" name="description" class="form-control" placeholder="车辆描述信息"></textarea>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i>保存</button>
                    <a href="${pageContext.request.contextPath}/admin/car?action=list" class="btn btn-secondary"><i class="fas fa-times"></i>取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
