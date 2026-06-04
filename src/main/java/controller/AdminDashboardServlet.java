package controller;

import dao.UserDao;
import dao.CarDao;
import dao.OrderDao;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

/**
 * 后台管理首页Servlet
 * 负责加载后台管理首页的统计数据
 */
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private UserDao userDao = new UserDao();
    private CarDao carDao = new CarDao();
    private OrderDao orderDao = new OrderDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 验证管理员权限
        if (!checkAdminPermission(request, response)) {
            return;
        }

        // 获取统计数据
        int userCount = userDao.getUserCount();
        int carCount = getCarCount();
        int orderCount = getOrderCount();
        int todayOrderCount = getTodayOrderCount();

        // 设置属性
        request.setAttribute("userCount", userCount);
        request.setAttribute("carCount", carCount);
        request.setAttribute("orderCount", orderCount);
        request.setAttribute("todayOrderCount", todayOrderCount);

        // 转发到dashboard页面
        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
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
     * 获取车辆总数
     */
    private int getCarCount() {
        try {
            return carDao.getAllCars().size();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    /**
     * 获取订单总数
     */
    private int getOrderCount() {
        try {
            return orderDao.getAllOrders().size();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    /**
     * 获取今日订单数（当前简化实现，返回总订单数的1/10作为示例）
     * 实际项目中应该查询今天创建的订单
     */
    private int getTodayOrderCount() {
        try {
            // 这里可以扩展为查询今天的订单数
            // 当前简化实现，返回pending状态的订单数
            return orderDao.getOrdersByStatus("pending").size();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
}
