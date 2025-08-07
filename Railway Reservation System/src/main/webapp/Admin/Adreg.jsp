<%@ page import="com.net.adminDAO.AdminDAO, com.net.bean.AdminBean, java.sql.SQLException" %>
<%
// Verify passwords match
String password = request.getParameter("password");
String confirmPassword = request.getParameter("confirmPassword");

if(!password.equals(confirmPassword)) {
    response.sendRedirect("AdminReg.jsp?error=3");
    return;
}

AdminBean admin = new AdminBean();
admin.setFirstName(request.getParameter("firstName"));
admin.setLastName(request.getParameter("lastName"));
admin.setEmail(request.getParameter("email"));
admin.setUsername(request.getParameter("username"));
admin.setPassword(password);
admin.setAdminCode(request.getParameter("adminCode"));

try {
    int status = AdminDAO.registerAdmin(admin);
    
    switch(status) {
        case 1:
            response.sendRedirect("AdminLogin.jsp?reg=success");
            break;
        case 0:
            response.sendRedirect("AdminReg.jsp?error=1");
            break;
        case -1:
            response.sendRedirect("AdminReg.jsp?error=2");
            break;
        default:
            response.sendRedirect("AdminReg.jsp?error=0");
    }
} catch(SQLException e) {
    e.printStackTrace();
    response.sendRedirect("AdminReg.jsp?error=0");
}
%>