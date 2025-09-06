<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import ="java.sql.*" %>
<%@ page import = "utils.Conexion" %>

<html>
<head>
    <title>Buscador</title>
</head>
<body>
<form action="Buscador.jsp" method="post">
    <label>Especialidad</label>
    <select name="Especialidad">
        <option value=""></option>
        <%
            try {
                Connection conn = Conexion.getConnection();
                CallableStatement cstmt = conn.prepareCall("{CALL obt_espec()}");
                ResultSet rs = cstmt.executeQuery();

                while (rs.next()) {
                    int espec_id = rs.getInt("codEspec");
                    String especialidad = rs.getString("descripcionEsp");
        %>
        <option value = "<%= espec_id %>"><%= especialidad %></option>
        <%
                }
            } catch(Exception e) {
                out.println(e);
            }
        %>
    </select><br>
    <label>Tipo</label>
    <select name="Tipo">
        <option value=""></option>
        <%
            try {
                Connection conn = Conexion.getConnection();
                CallableStatement cstmt = conn.prepareCall("{CALL obt_tipo()}");
                ResultSet rs = cstmt.executeQuery();

                while (rs.next()) {
                    int tipo_id = rs.getInt("codTipoMed");
                    String tipo = rs.getString("descripcion");
        %>
        <option value = "<%= tipo_id %>"><%= tipo %></option>
        <%
                }
            } catch(Exception e) {
                out.println(e);
            }
        %>
    </select><br>
    <input type="submit" value="Buscar">
</form>

<%
    try {
        Connection conn = Conexion.getConnection();
        CallableStatement cstmt = conn.prepareCall("{CALL obt_resultados(?, ?)}");

        String especialidad = request.getParameter("Especialidad");
        String tipo = request.getParameter("Tipo");

        if (especialidad == null || especialidad.isEmpty()) {
            cstmt.setNull(1, java.sql.Types.INTEGER);
        } else {
            cstmt.setInt(1, Integer.parseInt(especialidad));
        }

        if (tipo == null || tipo.isEmpty()) {
            cstmt.setNull(2, java.sql.Types.INTEGER);
        } else {
            cstmt.setInt(2, Integer.parseInt(tipo));
        }

        ResultSet rs = cstmt.executeQuery();
%>

<table border = "1" cellpadding="5" cellspacing="0">
    <tr>
        <th>Descripción</th>
        <th>Fabri.</th>
        <th>Venc.</th>
        <th>Presentación</th>
        <th>Stock</th>
        <th>Precio Uni.</th>
        <th>Precio Pres.</th>
        <th>Tipo</th>
        <th>Marca</th>
        <th>Especialidad</th>
    </tr>

    <%
        while (rs.next()) {
            String desc = rs.getString("descripcionMed");
            java.sql.Date fab = rs.getDate("fechaFabricacion");
            java.sql.Date ven = rs.getDate("fechaVencimiento");
            String pres = rs.getString("presentacion");
            int stock = rs.getInt("stock");
            Double precUni = rs.getDouble("precioVentaUni");
            Double precPres = rs.getDouble("precioVentaPres");
            String espec = rs.getString("descripcionEsp");
            String marca = rs.getString("Marca");
            String tip = rs.getString("descripcion");
    %>

    <tr>
        <td><%= desc %></td>
        <td><%= fab %></td>
        <td><%= ven%></td>
        <td><%= pres %></td>
        <td><%= stock %></td>
        <td><%= precUni %></td>
        <td><%= precPres %></td>
        <td><%= tip %></td>
        <td><%= marca %></td>
        <td><%= espec %></td>
    </tr>

    <%
        }
    %>

</table>

<%
    } catch (SQLException e) {
        out.println(e);
    }
%>
</body>
</html>