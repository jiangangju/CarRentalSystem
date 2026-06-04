package listener;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import lombok.var;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * 应用上下文监听器
 * 监听应用的启动和关闭，记录系统运行时间和基本信息
 */
@WebListener
public class ContextListener implements ServletContextListener {
    
    // 应用启动时间
    private static final String START_TIME_KEY = "applicationStartTime";
    
    /**
     * 应用启动时执行
     */
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // 获取ServletContext
        var context = sce.getServletContext();
        
        // 记录启动时间
        LocalDateTime startTime = LocalDateTime.now();
        context.setAttribute(START_TIME_KEY, startTime);
        
        // 格式化时间
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String formattedTime = startTime.format(formatter);
        
        // 获取应用信息
        String contextPath = context.getContextPath();
        String appName = context.getServletContextName();
        
        // 输出启动信息到控制台
        System.out.println("\n========================================");
        System.out.println("  汽车租赁系统启动中...");
        System.out.println("========================================");
        System.out.println("应用名称: " + (appName != null ? appName : "CarRentalSystem"));
        System.out.println("上下文路径: " + contextPath);
        System.out.println("启动时间: " + formattedTime);
        System.out.println("Servlet版本: " + context.getMajorVersion() + "." + context.getMinorVersion());
        System.out.println("========================================");
        System.out.println("✓ 系统启动成功！");
        System.out.println("✓ 访问地址: http://localhost:8080" + contextPath);
        System.out.println("✓ 管理后台: http://localhost:8080" + contextPath + "/admin/dashboard");
        System.out.println("✓ 默认管理员: admin / admin123");
        System.out.println("========================================\n");
    }
    
    /**
     * 应用关闭时执行
     */
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 获取ServletContext
        var context = sce.getServletContext();
        
        // 获取启动时间
        LocalDateTime startTime = (LocalDateTime) context.getAttribute(START_TIME_KEY);
        
        if (startTime != null) {
            // 计算运行时长
            LocalDateTime endTime = LocalDateTime.now();
            long seconds = java.time.Duration.between(startTime, endTime).getSeconds();
            
            long hours = seconds / 3600;
            long minutes = (seconds % 3600) / 60;
            long secs = seconds % 60;
            
            // 格式化时间
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
            
            // 输出关闭信息
            System.out.println("\n========================================");
            System.out.println("  汽车租赁系统正在关闭...");
            System.out.println("========================================");
            System.out.println("启动时间: " + startTime.format(formatter));
            System.out.println("关闭时间: " + endTime.format(formatter));
            System.out.println("运行时长: " + hours + "小时 " + minutes + "分钟 " + secs + "秒");
            System.out.println("========================================");
            System.out.println("✓ 系统已安全关闭");
            System.out.println("========================================\n");
        }
    }
}
