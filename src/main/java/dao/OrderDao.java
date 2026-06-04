package dao;

import model.Order;
import model.User;
import model.Car;
import utils.JDBCUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDao {

    // 创建订单
    public boolean createOrder(Order order) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            conn.setAutoCommit(false);

            // 插入订单
            String sql = "INSERT INTO orders (user_id, car_id, start_date, end_date, total_days, total_amount, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, order.getUserId());
            pstmt.setInt(2, order.getCarId());
            pstmt.setDate(3, new java.sql.Date(order.getStartDate().getTime()));
            pstmt.setDate(4, new java.sql.Date(order.getEndDate().getTime()));
            pstmt.setInt(5, order.getTotalDays());
            pstmt.setBigDecimal(6, order.getTotalAmount());
            pstmt.setString(7, order.getStatus());

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                // 更新车辆状态为已租赁
                String updateCarSql = "UPDATE cars SET status = 'rented' WHERE car_id = ?";
                try (PreparedStatement pstmt2 = conn.prepareStatement(updateCarSql)) {
                    pstmt2.setInt(1, order.getCarId());
                    pstmt2.executeUpdate();
                }

                conn.commit();
                return true;
            }

            conn.rollback();
            return false;
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException e) {
                e.printStackTrace();
            }
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 获取用户的所有订单
    public List<Order> getOrdersByUserId(int userId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Order> orderList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT o.*, u.username, u.phone, u.email, c.car_number, c.brand, c.model " +
                    "FROM orders o " +
                    "JOIN users u ON o.user_id = u.user_id " +
                    "JOIN cars c ON o.car_id = c.car_id " +
                    "WHERE o.user_id = ? " +
                    "ORDER BY o.create_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return orderList;
    }

    // 获取所有订单（管理员用）
    public List<Order> getAllOrders() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Order> orderList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT o.*, u.username, u.phone, u.email, c.car_number, c.brand, c.model " +
                    "FROM orders o " +
                    "JOIN users u ON o.user_id = u.user_id " +
                    "JOIN cars c ON o.car_id = c.car_id " +
                    "ORDER BY o.create_time DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return orderList;
    }

    // 更新订单状态
    public boolean updateOrderStatus(int orderId, String status) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 取消订单
    public boolean cancelOrder(int orderId, int carId) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            conn.setAutoCommit(false);

            // 更新订单状态为取消
            String sql = "UPDATE orders SET status = 'cancelled' WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                // 更新车辆状态为可用
                String updateCarSql = "UPDATE cars SET status = 'available' WHERE car_id = ?";
                try (PreparedStatement pstmt2 = conn.prepareStatement(updateCarSql)) {
                    pstmt2.setInt(1, carId);
                    pstmt2.executeUpdate();
                }

                conn.commit();
                return true;
            }

            conn.rollback();
            return false;
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException e) {
                e.printStackTrace();
            }
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 从ResultSet中提取Order对象
    private Order extractOrderFromResultSet(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));
        order.setCarId(rs.getInt("car_id"));
        order.setStartDate(rs.getDate("start_date"));
        order.setEndDate(rs.getDate("end_date"));
        order.setTotalDays(rs.getInt("total_days"));
        order.setTotalAmount(rs.getBigDecimal("total_amount"));
        order.setStatus(rs.getString("status"));
        order.setCreateTime(rs.getTimestamp("create_time"));

        // 设置用户信息
        User user = new User();
        user.setUsername(rs.getString("username"));
        user.setPhone(rs.getString("phone"));
        user.setEmail(rs.getString("email"));
        order.setUser(user);

        // 设置车辆信息
        Car car = new Car();
        car.setCarNumber(rs.getString("car_number"));
        car.setBrand(rs.getString("brand"));
        car.setModel(rs.getString("model"));
        order.setCar(car);

        return order;
    }

    /**
     * 根据状态筛选订单
     * @param status 订单状态（为null或空字符串表示不限）
     * @return 订单列表
     */
    public List<Order> getOrdersByStatus(String status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Order> orderList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT o.*, u.username, u.phone, u.email, c.car_number, c.brand, c.model " +
                    "FROM orders o " +
                    "JOIN users u ON o.user_id = u.user_id " +
                    "JOIN cars c ON o.car_id = c.car_id " +
                    "WHERE o.status = ? " +
                    "ORDER BY o.create_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return orderList;
    }

    /**
     * 根据用户ID和状态筛选订单
     * @param userId 用户ID（为null或-1表示不限）
     * @param status 订单状态（为null或空字符串表示不限）
     * @return 订单列表
     */
    public List<Order> filterOrders(Integer userId, String status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Order> orderList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            StringBuilder sql = new StringBuilder(
                    "SELECT o.*, u.username, u.phone, u.email, c.car_number, c.brand, c.model " +
                    "FROM orders o " +
                    "JOIN users u ON o.user_id = u.user_id " +
                    "JOIN cars c ON o.car_id = c.car_id " +
                    "WHERE 1=1");
            
            // 根据条件动态构建SQL
            if (userId != null && userId > 0) {
                sql.append(" AND o.user_id = ?");
            }
            if (status != null && !status.isEmpty()) {
                sql.append(" AND o.status = ?");
            }
            sql.append(" ORDER BY o.create_time DESC");

            pstmt = conn.prepareStatement(sql.toString());
            
            // 设置参数
            int paramIndex = 1;
            if (userId != null && userId > 0) {
                pstmt.setInt(paramIndex++, userId);
            }
            if (status != null && !status.isEmpty()) {
                pstmt.setString(paramIndex++, status);
            }
            
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return orderList;
    }

    /**
     * 删除订单
     * @param orderId 订单ID
     * @return 是否成功
     */
    public boolean deleteOrder(int orderId) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "DELETE FROM orders WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    /**
     * 根据ID获取订单详情
     * @param orderId 订单ID
     * @return 订单对象
     */
    public Order getOrderById(int orderId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Order order = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT o.*, u.username, u.phone, u.email, c.car_number, c.brand, c.model " +
                    "FROM orders o " +
                    "JOIN users u ON o.user_id = u.user_id " +
                    "JOIN cars c ON o.car_id = c.car_id " +
                    "WHERE o.order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                order = extractOrderFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return order;
    }
}
