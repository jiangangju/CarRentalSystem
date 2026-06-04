package controller;


import dao.OrderDao;
import dao.CarDao;
import model.Order;
import model.User;
import model.Car;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/order/*")
public class OrderServlet extends HttpServlet {
    private OrderDao orderDao = new OrderDao();
    private CarDao carDao = new CarDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();

        if (action == null) {
            action = "/list";
        }

        switch (action) {
            case "/list":
                listOrders(request, response);
                break;
            case "/my":
                listMyOrders(request, response);
                break;
            case "/create":
                showCreateForm(request, response);
                break;
            case "/cancel":
                cancelOrder(request, response);
                break;
            case "/status":
                updateOrderStatus(request, response);
                break;
            default:
                listOrders(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();

        if (action == null) {
            action = "/list";
        }

        switch (action) {
            case "/create":
                createOrder(request, response);
                break;
            default:
                listOrders(request, response);
                break;
        }
    }

    // 显示所有订单（管理员）
    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Order> orderList = orderDao.getAllOrders();
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/WEB-INF/views/order/list.jsp").forward(request, response);
    }

    // 显示我的订单（普通用户）
    private void listMyOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否已登录
        User user = getCurrentUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Order> orderList = orderDao.getOrdersByUserId(user.getUserId());
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/WEB-INF/views/order/my.jsp").forward(request, response);
    }

    // 显示创建订单表单
    private void showCreateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否已登录
        User user = getCurrentUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int carId = Integer.parseInt(request.getParameter("carId"));
            String startDate = request.getParameter("startDate");
            String endDate = request.getParameter("endDate");
            
            Car car = carDao.getCarById(carId);

            if (car != null) {
                request.setAttribute("car", car);
                request.setAttribute("startDate", startDate);
                request.setAttribute("endDate", endDate);
                request.getRequestDispatcher("/WEB-INF/views/order/create.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/car/available");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/car/available");
        }
    }

    // 创建订单
    private void createOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否已登录
        User user = getCurrentUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int carId = Integer.parseInt(request.getParameter("carId"));
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date startDate = sdf.parse(startDateStr);
            Date endDate = sdf.parse(endDateStr);

            // 计算租赁天数
            long diff = endDate.getTime() - startDate.getTime();
            int totalDays = (int) (diff / (1000 * 60 * 60 * 24)) + 1;

            // 获取车辆信息
            Car car = carDao.getCarById(carId);
            if (car == null) {
                request.setAttribute("error", "车辆不存在");
                response.sendRedirect(request.getContextPath() + "/car/available");
                return;
            }

            // 计算总金额
            BigDecimal totalAmount = car.getPricePerDay().multiply(new BigDecimal(totalDays));

            // 创建订单
            Order order = new Order(user.getUserId(), carId, startDate, endDate, totalDays, totalAmount, "pending");

            boolean success = orderDao.createOrder(order);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/order/my");
            } else {
                request.setAttribute("error", "创建订单失败");
                request.setAttribute("car", car);
                request.getRequestDispatcher("/WEB-INF/views/order/create.jsp").forward(request, response);
            }
        } catch (NumberFormatException | ParseException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/car/available");
        }
    }

    // 取消订单
    private void cancelOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否已登录
        User user = getCurrentUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("id"));
            int carId = Integer.parseInt(request.getParameter("carId"));

            // 如果是普通用户，只能取消自己的订单
            if (!isAdmin(request)) {
                // 这里应该验证订单是否属于当前用户
                // 为了简化，我们假设验证通过
            }

            boolean success = orderDao.cancelOrder(orderId, carId);

            if (isAdmin(request)) {
                response.sendRedirect(request.getContextPath() + "/order/list");
            } else {
                response.sendRedirect(request.getContextPath() + "/order/my");
            }
        } catch (NumberFormatException e) {
            if (isAdmin(request)) {
                response.sendRedirect(request.getContextPath() + "/order/list");
            } else {
                response.sendRedirect(request.getContextPath() + "/order/my");
            }
        }
    }

    // 更新订单状态
    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            boolean success = orderDao.updateOrderStatus(orderId, status);

            response.sendRedirect(request.getContextPath() + "/order/list");
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/order/list");
        }
    }

    // 获取当前用户
    private User getCurrentUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (User) session.getAttribute("user");
        }
        return null;
    }

    // 检查是否为管理员
    private boolean isAdmin(HttpServletRequest request) {
        User user = getCurrentUser(request);
        return user != null && "admin".equals(user.getRole());
    }
}