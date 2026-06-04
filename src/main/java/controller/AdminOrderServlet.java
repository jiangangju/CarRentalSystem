package controller;

import dao.OrderDao;
import model.Order;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.List;

/**
 * 后台管理-订单管理Servlet
 * 处理订单的管理操作：列表、状态修改、删除、筛选
 */
@WebServlet("/admin/order")
public class AdminOrderServlet extends HttpServlet {
    private OrderDao orderDao = new OrderDao();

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
                listOrders(request, response);
                break;
            case "delete":
                deleteOrder(request, response);
                break;
            case "filter":
                filterOrders(request, response);
                break;
            case "updateStatus":
                showUpdateStatusForm(request, response);
                break;
            default:
                listOrders(request, response);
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

        if ("updateStatus".equals(action)) {
            updateOrderStatus(request, response);
        } else {
            listOrders(request, response);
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

    /**显示订单列表*/
    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取所有订单
        List<Order> orderList = orderDao.getAllOrders();
        
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/WEB-INF/views/admin/order-list.jsp").forward(request, response);
    }

    /**删除订单*/
    private void deleteOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("id"));

        boolean success = orderDao.deleteOrder(orderId);

        if (success) {
            try {
                String message = URLEncoder.encode("删除订单成功", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list&success=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
            }
        } else {
            try {
                String message = URLEncoder.encode("删除订单失败", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
            }
        }
    }

    /**筛选订单*/
    private void filterOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String status = request.getParameter("status");
        String userIdStr = request.getParameter("userId");

        Integer userId = null;
        if (userIdStr != null && !userIdStr.trim().isEmpty()) {
            try {
                userId = Integer.parseInt(userIdStr);
            } catch (NumberFormatException e) {
                userId = null;
            }
        }

        List<Order> orderList = orderDao.filterOrders(userId, status);
        
        request.setAttribute("orderList", orderList);
        request.setAttribute("filterStatus", status);
        request.setAttribute("filterUserId", userId);
        request.getRequestDispatcher("/WEB-INF/views/admin/order-list.jsp").forward(request, response);
    }
    /**显示更新订单状态表单（通过AJAX直接更新，此方法备用）*/
    private void showUpdateStatusForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("id"));
        Order order = orderDao.getOrderById(orderId);

        if (order != null) {
            request.setAttribute("order", order);
            request.getRequestDispatcher("/WEB-INF/views/admin/order-list.jsp").forward(request, response);
        } else {
            try {
                String message = URLEncoder.encode("订单不存在", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
            }
        }
    }

    /**更新订单状态*/
    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String status = request.getParameter("status");

            // 验证状态值
            if (!isValidStatus(status)) {
                try {
                    String message = URLEncoder.encode("无效的订单状态", "UTF-8");
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list&error=" + message);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
                }
                return;
            }

            boolean success = orderDao.updateOrderStatus(orderId, status);

            if (success) {
                try {
                    String message = URLEncoder.encode("更新订单状态成功", "UTF-8");
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list&success=" + message);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
                }
            } else {
                try {
                    String message = URLEncoder.encode("更新订单状态失败", "UTF-8");
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list&error=" + message);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                    response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            try {
                String message = URLEncoder.encode("更新订单状态失败", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list&error=" + message);
            } catch (UnsupportedEncodingException ex) {
                ex.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/order?action=list");
            }
        }
    }

    /**
     * 验证订单状态是否有效
     */
    private boolean isValidStatus(String status) {
        if (status == null || status.trim().isEmpty()) {
            return false;
        }
        
        // 订单状态：pending（待确认）、confirmed（已确认）、in_progress（进行中）、completed（已完成）、cancelled（已取消）
        return status.equals("pending") || status.equals("confirmed") || 
               status.equals("in_progress") || status.equals("completed") || 
               status.equals("cancelled");
    }
}
