package dao;



import model.Car;
import utils.JDBCUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CarDao {
    // 获取所有可用车辆
    public List<Car> getAvailableCars() {
        return getCarsByStatus("available");
    }
    // 按状态获取车辆
    public List<Car> getCarsByStatus(String status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Car> carList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT * FROM cars WHERE status = ? ORDER BY create_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Car car = extractCarFromResultSet(rs);
                carList.add(car);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return carList;
    }

    // 获取所有车辆
    public List<Car> getAllCars() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Car> carList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT * FROM cars ORDER BY create_time DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Car car = extractCarFromResultSet(rs);
                carList.add(car);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return carList;
    }

    // 根据ID获取车辆
    public Car getCarById(int carId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Car car = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT * FROM cars WHERE car_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, carId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                car = extractCarFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return car;
    }

    // 添加车辆
    public boolean addCar(Car car) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "INSERT INTO cars (car_number, brand, model, type, color, price_per_day, status, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, car.getCarNumber());
            pstmt.setString(2, car.getBrand());
            pstmt.setString(3, car.getModel());
            pstmt.setString(4, car.getType());
            pstmt.setString(5, car.getColor());
            pstmt.setBigDecimal(6, car.getPricePerDay());
            pstmt.setString(7, car.getStatus());
            pstmt.setString(8, car.getDescription());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 更新车辆
    public boolean updateCar(Car car) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "UPDATE cars SET brand = ?, model = ?, type = ?, color = ?, price_per_day = ?, status = ?, description = ? WHERE car_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, car.getBrand());
            pstmt.setString(2, car.getModel());
            pstmt.setString(3, car.getType());
            pstmt.setString(4, car.getColor());
            pstmt.setBigDecimal(5, car.getPricePerDay());
            pstmt.setString(6, car.getStatus());
            pstmt.setString(7, car.getDescription());
            pstmt.setInt(8, car.getCarId());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 删除车辆
    public boolean deleteCar(int carId) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "DELETE FROM cars WHERE car_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, carId);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 更新车辆状态
    public boolean updateCarStatus(int carId, String status) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "UPDATE cars SET status = ? WHERE car_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            pstmt.setInt(2, carId);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }

    // 从ResultSet中提取Car对象
    private Car extractCarFromResultSet(ResultSet rs) throws SQLException {
        Car car = new Car();
        car.setCarId(rs.getInt("car_id"));
        car.setCarNumber(rs.getString("car_number"));
        car.setBrand(rs.getString("brand"));
        car.setModel(rs.getString("model"));
        car.setType(rs.getString("type"));
        car.setColor(rs.getString("color"));
        car.setPricePerDay(rs.getBigDecimal("price_per_day"));
        car.setStatus(rs.getString("status"));
        car.setDescription(rs.getString("description"));
        car.setImageUrl(rs.getString("image_url"));
        car.setCreateTime(rs.getTimestamp("create_time"));
        return car;
    }

    /**
     * 根据条件搜索车辆（支持品牌、型号、车牌号等模糊查询）
     * @param keyword 搜索关键词
     * @return 车辆列表
     */
    public List<Car> searchCars(String keyword) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Car> carList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            String sql = "SELECT * FROM cars WHERE brand LIKE ? OR model LIKE ? OR car_number LIKE ? OR type LIKE ? ORDER BY create_time DESC";
            pstmt = conn.prepareStatement(sql);
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);
            pstmt.setString(4, searchPattern);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Car car = extractCarFromResultSet(rs);
                carList.add(car);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return carList;
    }

    /**
     * 根据状态和搜索条件筛选车辆
     * @param status 车辆状态（为null或空字符串表示不限）
     * @param keyword 搜索关键词（为null或空字符串表示不限）
     * @return 车辆列表
     */
    public List<Car> filterCars(String status, String keyword) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Car> carList = new ArrayList<>();

        try {
            conn = JDBCUtils.getConnection();
            StringBuilder sql = new StringBuilder("SELECT * FROM cars WHERE 1=1");
            
            // 根据条件动态构建SQL
            if (status != null && !status.isEmpty()) {
                sql.append(" AND status = ?");
            }
            if (keyword != null && !keyword.isEmpty()) {
                sql.append(" AND (brand LIKE ? OR model LIKE ? OR car_number LIKE ? OR type LIKE ?)");
            }
            sql.append(" ORDER BY create_time DESC");

            pstmt = conn.prepareStatement(sql.toString());
            
            // 设置参数
            int paramIndex = 1;
            if (status != null && !status.isEmpty()) {
                pstmt.setString(paramIndex++, status);
            }
            if (keyword != null && !keyword.isEmpty()) {
                String searchPattern = "%" + keyword + "%";
                pstmt.setString(paramIndex++, searchPattern);
                pstmt.setString(paramIndex++, searchPattern);
                pstmt.setString(paramIndex++, searchPattern);
                pstmt.setString(paramIndex++, searchPattern);
            }
            
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Car car = extractCarFromResultSet(rs);
                carList.add(car);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtils.close(conn, pstmt, rs);
        }

        return carList;
    }

    /**
     * 更新车辆完整信息（包含车牌号）
     * @param car 车辆对象
     * @return 是否成功
     */
    public boolean updateCarFull(Car car) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtils.getConnection();
            String sql = "UPDATE cars SET car_number = ?, brand = ?, model = ?, type = ?, color = ?, price_per_day = ?, status = ?, description = ? WHERE car_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, car.getCarNumber());
            pstmt.setString(2, car.getBrand());
            pstmt.setString(3, car.getModel());
            pstmt.setString(4, car.getType());
            pstmt.setString(5, car.getColor());
            pstmt.setBigDecimal(6, car.getPricePerDay());
            pstmt.setString(7, car.getStatus());
            pstmt.setString(8, car.getDescription());
            pstmt.setInt(9, car.getCarId());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            JDBCUtils.close(conn, pstmt);
        }
    }
}
