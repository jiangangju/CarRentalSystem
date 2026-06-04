package filter;

import model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter({
        "/order/*",
        "/car/add",
        "/car/edit",
        "/car/delete",
        "/admin/*"
})

public class LoginFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化代码
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        // 获取请求路径
        String path = req.getServletPath();
        System.out.println("LoginFilter拦截路径: " + path);

        // 排除对 JSP 页面的过滤
        if (path.endsWith(".jsp")) {
            chain.doFilter(request, response);
            return;
        }

        // 排除对资源文件（CSS、JS、图片等）的过滤
        if (path.startsWith("/css/") || path.startsWith("/js/") ||
                path.startsWith("/images/") || path.startsWith("/fonts/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);

        // 检查用户是否已登录
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("用户未登录，重定向到登录页面");
            // 未登录，重定向到登录页面
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        System.out.println("当前用户: " + user.getUsername() + ", 角色: " + user.getRole());

        // 检查管理员权限
        if (path.startsWith("/admin") || path.startsWith("/car/add") ||
                path.startsWith("/car/edit") || path.startsWith("/car/delete")) {
            if (!"admin".equals(user.getRole())) {
                System.out.println("权限不足，非管理员访问管理员页面");
                // 不是管理员，重定向到首页
                res.sendRedirect(req.getContextPath() + "/index.jsp");
                return;
            }
        }

        System.out.println("LoginFilter放行请求: " + path);
        chain.doFilter(req, res);
    }

    @Override
    public void destroy() {
        // 销毁代码
    }
}
