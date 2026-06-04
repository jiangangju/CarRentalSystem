package controller;

import dao.CarDao;
import model.Car;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.math.BigDecimal;
import java.util.List;

/**
 * 后台管理-车辆管理Servlet
 * 处理车辆的CRUD操作：列表、添加、编辑、删除、搜索
 */
@WebServlet("/admin/car")
public class AdminCarServlet extends HttpServlet {
    private CarDao carDao = new CarDao();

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
                listCars(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteCar(request, response);
                break;
            case "search":
                searchCars(request, response);
                break;
            case "filter":
                filterCars(request, response);
                break;
            default:
                listCars(request, response);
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
            addCar(request, response);
        } else if ("update".equals(action)) {
            updateCar(request, response);
        } else {
            listCars(request, response);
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
     * 显示车辆列表
     */
    private void listCars(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取所有车辆
        List<Car> carList = carDao.getAllCars();
        
        request.setAttribute("carList", carList);
        request.getRequestDispatcher("/WEB-INF/views/admin/car-list.jsp").forward(request, response);
    }

    /**
     * 显示添加车辆表单
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/admin/car-add.jsp").forward(request, response);
    }

    /**
     * 添加车辆
     */
    private void addCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // 获取表单参数
            String carNumber = request.getParameter("carNumber");
            String brand = request.getParameter("brand");
            String model = request.getParameter("model");
            String type = request.getParameter("type");
            String color = request.getParameter("color");
            String pricePerDayStr = request.getParameter("pricePerDay");
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            // 验证输入
            if (carNumber == null || carNumber.trim().isEmpty() ||
                brand == null || brand.trim().isEmpty() ||
                model == null || model.trim().isEmpty()) {
                request.setAttribute("error", "车牌号、品牌和型号不能为空");
                request.getRequestDispatcher("/WEB-INF/views/admin/car-add.jsp").forward(request, response);
                return;
            }

            // 解析价格
            BigDecimal pricePerDay = new BigDecimal(pricePerDayStr);

            // 创建车辆对象
            Car car = new Car(carNumber, brand, model, type, color, pricePerDay, status, description);

            // 保存到数据库
            boolean success = carDao.addCar(car);

            if (success) {
                try {
                    String message = URLEncoder.encode("添加车辆成功", "UTF-8");
                    response.sendRedirect(request.getContextPath() + "/admin/car?action=list&success=" + message);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                    response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
                }
            } else {
                request.setAttribute("error", "添加车辆失败");
                request.getRequestDispatcher("/WEB-INF/views/admin/car-add.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "添加车辆失败：" + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/admin/car-add.jsp").forward(request, response);
        }
    }

    /**
     * 显示编辑车辆表单
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int carId = Integer.parseInt(request.getParameter("id"));
        Car car = carDao.getCarById(carId);

        if (car != null) {
            request.setAttribute("car", car);
            request.getRequestDispatcher("/WEB-INF/views/admin/car-edit.jsp").forward(request, response);
        } else {
            try {
                String message = URLEncoder.encode("车辆不存在", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
            }
        }
    }

    /**
     * 更新车辆信息
     */
    private void updateCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // 获取表单参数
            int carId = Integer.parseInt(request.getParameter("carId"));
            String carNumber = request.getParameter("carNumber");
            String brand = request.getParameter("brand");
            String model = request.getParameter("model");
            String type = request.getParameter("type");
            String color = request.getParameter("color");
            String pricePerDayStr = request.getParameter("pricePerDay");
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            // 解析价格
            BigDecimal pricePerDay = new BigDecimal(pricePerDayStr);

            // 创建车辆对象
            Car car = new Car();
            car.setCarId(carId);
            car.setCarNumber(carNumber);
            car.setBrand(brand);
            car.setModel(model);
            car.setType(type);
            car.setColor(color);
            car.setPricePerDay(pricePerDay);
            car.setStatus(status);
            car.setDescription(description);

            // 保存到数据库
            boolean success = carDao.updateCarFull(car);

            if (success) {
                try {
                    String message = URLEncoder.encode("更新车辆成功", "UTF-8");
                    response.sendRedirect(request.getContextPath() + "/admin/car?action=list&success=" + message);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                    response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
                }
            } else {
                request.setAttribute("error", "更新车辆失败");
                request.setAttribute("car", car);
                request.getRequestDispatcher("/WEB-INF/views/admin/car-edit.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            try {
                String message = URLEncoder.encode("更新车辆失败", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list&error=" + message);
            } catch (UnsupportedEncodingException ex) {
                ex.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
            }
        }
    }

    /**
     * 删除车辆
     */
    private void deleteCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int carId = Integer.parseInt(request.getParameter("id"));

        boolean success = carDao.deleteCar(carId);

        if (success) {
            try {
                String message = URLEncoder.encode("删除车辆成功", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list&success=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
            }
        } else {
            try {
                String message = URLEncoder.encode("删除车辆失败", "UTF-8");
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list&error=" + message);
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin/car?action=list");
            }
        }
    }

    /**
     * 搜索车辆
     */
    private void searchCars(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");

        if (keyword == null || keyword.trim().isEmpty()) {
            listCars(request, response);
            return;
        }

        List<Car> carList = carDao.searchCars(keyword);
        
        request.setAttribute("carList", carList);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/views/admin/car-list.jsp").forward(request, response);
    }

    /**
     * 筛选车辆
     */
    private void filterCars(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String status = request.getParameter("status");
        String keyword = request.getParameter("keyword");

        List<Car> carList = carDao.filterCars(status, keyword);
        
        request.setAttribute("carList", carList);
        request.setAttribute("filterStatus", status);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/views/admin/car-list.jsp").forward(request, response);
    }
}
