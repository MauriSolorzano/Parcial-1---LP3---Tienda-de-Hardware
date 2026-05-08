<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Parcial_LP3.Inicio" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="style.css" rel="stylesheet" type="text/css" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="menu-container">
    <h1>Tienda de Hardware - Panel de Control</h1>
    
    <nav>
        <ul>
            <li><asp:HyperLink ID="lnkAlta" runat="server" NavigateUrl="~/Alta.aspx">Cargar Nuevo Producto</asp:HyperLink></li>
            <li><asp:HyperLink ID="lnkConsulta" runat="server" NavigateUrl="~/Consulta.aspx">Listado de Productos</asp:HyperLink></li>
            <li><asp:HyperLink ID="lnkModificar" runat="server" NavigateUrl="~/Modificacion.aspx">Modificar Producto</asp:HyperLink></li>
            <li><asp:HyperLink ID="lnkBaja" runat="server" NavigateUrl="~/Baja.aspx">Eliminar Producto</asp:HyperLink></li>
        </ul>
    </nav>
</div>
    </form>
</body>
</html>
