-- 后台管理功能初始化脚本
-- 用于添加默认管理员账户

-- 添加默认管理员账户（用户名：admin，密码：admin123）
-- 密码已通过MD5加密：admin123 -> 0192023a7bbd73250516f069df18b500
INSERT INTO users (username, password, phone, email, role, create_time)
SELECT 'admin', '0192023a7bbd73250516f069df18b500', '13800138000', 'admin@carrental.com', 'admin', NOW()
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE username = 'admin'
);

-- 验证管理员账户是否创建成功
SELECT user_id, username, role, email, create_time 
FROM users 
WHERE username = 'admin' AND role = 'admin';

-- 说明：
-- 默认管理员账户信息：
-- 用户名：admin
-- 密码：admin123
-- 角色：admin
-- 邮箱：admin@carrental.com
-- 手机：13800138000
--
-- 管理员可以通过后台管理系统修改自己的密码和其他信息
-- 登录后访问：http://localhost:8080/项目名/admin/dashboard.jsp
