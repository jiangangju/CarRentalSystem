package controller;

import dao.UserDao;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.List;

/**
 * 后台管理-用户管理Servlet
 * 处理用户的CRUD操作：列表、添加、编辑、删除、搜索
 */
@WebServlet("/admin/user")
public class AdminUserServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取操作类型
        String action = request.getParameter("action");
        
        // 验证管理员权限
        if (!checkAdminPermission(request, response)) {
            return;
        }

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listUsers(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteUser(request, response);
                break;
            case "search":
                searchUsers(request, response);
                break;
            default:
                listUsers(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        // 验证管理员权限
        if (!checkAdminPermission(request, response)) {
            return;
        }

        if ("add".equals(action)) {
            addUser(request, response);
        } else if ("update".equals(action)) {
            updateUser(request, response);
        } else {
            listUsers(request, response);
        }
    }

    /**
     * 验证管理员权限
     */
    private boolean checkAdminPermission(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        User currentUser = (User) session.getAttribute("user");
        if (!"admin".equals(currentUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return false;
        }

        return true;
    }

    /**
     * 显示用户列表
     */
    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取所有用户
        List<User> userList = userDao.getAllUsers();
        
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("/WEB-INF/views/admin/user-list.jsp").forward(request, response);
    }

    /**
     * 显示添加用户表单
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/admin/user-add.jsp").forward(request, response);
    }

    /**
     * 添加用户
     */
    private void addUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取表单参数
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        // 验证输入
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "用户名和密码不能为空");
            request.getRequestDispatcher("/WEB-INF/views/admin/user-add.jsp").forward(request, response);
            return;
        }

        // 检查用户名是否已存在
        if (userDao.checkUsernameExists(username)) {
            request.setAttribute("error", "用户名已存在");
            request.getRequestDispatcher("/WEB-INF/views/admin/user-add.jsp").forward(request, response);
            return;
        }

        // MD5加密密码
        String encryptedPassword = encryptPassword(password);

        // 创建用户对象
        User user = new User(username, encryptedPassword, phone, email, role);

        // 保存到数据库
        boolean success = userDao.register(user);

        if (success) {
            try {
                String message = URLEncoder.encode("添加用户成功", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&success=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
        } else {
            request.setAttribute("error", "添加用户失败");
            request.getRequestDispatcher("/WEB-INF/views/admin/user-add.jsp").forward(request, response);
        }
    }

    /**
     * 显示编辑用户表单
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        User user = userDao.getUserById(userId);

        if (user != null) {
            request.setAttribute("user", user);
            request.getRequestDispatcher("/WEB-INF/views/admin/user-edit.jsp").forward(request, response);
        } else {
            try {
                String message = URLEncoder.encode("用户不存在", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
        }
    }

    /**
     * 更新用户信息
     */
    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取表单参数
        int userId = Integer.parseInt(request.getParameter("userId"));
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        // 获取原用户信息
        User user = userDao.getUserById(userId);
        if (user == null) {
            try {
                String message = URLEncoder.encode("用户不存在", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
            return;
        }

        // 更新用户信息
        user.setUsername(username);
        
        // 如果密码不为空，则更新密码（MD5加密）
        if (password != null && !password.trim().isEmpty()) {
            user.setPassword(encryptPassword(password));
        }
        
        user.setPhone(phone);
        user.setEmail(email);
        user.setRole(role);

        // 保存到数据库
        boolean success = userDao.updateUserByAdmin(user);

        if (success) {
            try {
                String message = URLEncoder.encode("更新用户成功", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&success=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
        } else {
            request.setAttribute("error", "更新用户失败");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/WEB-INF/views/admin/user-edit.jsp").forward(request, response);
        }
    }

    /**
     * 删除用户
     */
    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));

        boolean success = userDao.deleteUser(userId);

        if (success) {
            try {
                String message = URLEncoder.encode("删除用户成功", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&success=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
        } else {
            try {
                String message = URLEncoder.encode("删除用户失败", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/user?action=list");
            }
        }
    }

    /**
     * 搜索用户
     */
    private void searchUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");

        if (keyword == null || keyword.trim().isEmpty()) {
            listUsers(request, response);
            return;
        }

        List<User> userList = userDao.searchUsers(keyword);
        
        request.setAttribute("userList", userList);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/views/admin/user-list.jsp").forward(request, response);
    }

    /**
     * MD5加密方法
     */
    private String encryptPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] digest = md.digest(password.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return password;
        }
    }
}
