package controller;


import dao.CarDao;
import model.Car;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/car/*")
public class CarServlet extends HttpServlet {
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
                listCars(request, response);
                break;
            case "/available":
                listAvailableCars(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteCar(request, response);
                break;
            case "/detail":
                showCarDetail(request, response);
                break;
            default:
                listCars(request, response);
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
            case "/add":
                addCar(request, response);
                break;
            case "/edit":
                updateCar(request, response);
                break;
            default:
                listCars(request, response);
                break;
        }
    }

    // 显示车辆列表
    private void listCars(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Car> carList = carDao.getAllCars();
        request.setAttribute("carList", carList);
        request.getRequestDispatcher("/WEB-INF/views/car/list.jsp").forward(request, response);
    }

    // 显示可用车辆列表
    private void listAvailableCars(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Car> carList = carDao.getAvailableCars();
        request.setAttribute("carList", carList);
        request.getRequestDispatcher("/WEB-INF/views/car/available.jsp").forward(request, response);
    }

    // 显示添加车辆表单
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/car/add.jsp").forward(request, response);
    }

    // 显示编辑车辆表单
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int carId = Integer.parseInt(request.getParameter("id"));
            Car car = carDao.getCarById(carId);

            if (car != null) {
                request.setAttribute("car", car);
                request.getRequestDispatcher("/WEB-INF/views/car/edit.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/car/list");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/car/list");
        }
    }

    // 显示车辆详情
    private void showCarDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int carId = Integer.parseInt(request.getParameter("id"));
            Car car = carDao.getCarById(carId);

            if (car != null) {
                request.setAttribute("car", car);
                request.getRequestDispatcher("/WEB-INF/views/car/detail.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/car/available");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/car/available");
        }
    }

    // 添加车辆
    private void addCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String carNumber = request.getParameter("carNumber");
        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        String type = request.getParameter("type");
        String color = request.getParameter("color");
        BigDecimal pricePerDay = new BigDecimal(request.getParameter("pricePerDay"));
        String status = request.getParameter("status");
        String description = request.getParameter("description");

        Car car = new Car(carNumber, brand, model, type, color, pricePerDay, status, description);

        boolean success = carDao.addCar(car);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/car/list");
        } else {
            request.setAttribute("error", "添加车辆失败");
            request.getRequestDispatcher("/WEB-INF/views/car/add.jsp").forward(request, response);
        }
    }

    // 更新车辆
    private void updateCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int carId = Integer.parseInt(request.getParameter("carId"));
            String brand = request.getParameter("brand");
            String model = request.getParameter("model");
            String type = request.getParameter("type");
            String color = request.getParameter("color");
            BigDecimal pricePerDay = new BigDecimal(request.getParameter("pricePerDay"));
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            Car car = new Car();
            car.setCarId(carId);
            car.setBrand(brand);
            car.setModel(model);
            car.setType(type);
            car.setColor(color);
            car.setPricePerDay(pricePerDay);
            car.setStatus(status);
            car.setDescription(description);

            boolean success = carDao.updateCar(car);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/car/list");
            } else {
                request.setAttribute("error", "更新车辆失败");
                request.setAttribute("car", car);
                request.getRequestDispatcher("/WEB-INF/views/car/edit.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/car/list");
        }
    }

    // 删除车辆
    private void deleteCar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查是否为管理员
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int carId = Integer.parseInt(request.getParameter("id"));
            boolean success = carDao.deleteCar(carId);

            response.sendRedirect(request.getContextPath() + "/car/list");
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/car/list");
        }
    }

    // 检查是否为管理员
    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");
            return user != null && "admin".equals(user.getRole());
        }
        return false;
    }
}