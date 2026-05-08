<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Consulta.aspx.cs" Inherits="Parcial_LP3.Consulta" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="style.css" rel="stylesheet" type="text/css" />
    <title>Consulta de Productos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Listado de Productos de Hardware</h2>
            <hr />

            <asp:GridView ID="gvProductos" runat="server" AutoGenerateColumns="False" DataSourceID="dsConsulta">
                <Columns>
                    <asp:BoundField DataField="idProducto" HeaderText="ID" />
                    <asp:BoundField DataField="nombre" HeaderText="Producto" />
                    <asp:BoundField DataField="precio" HeaderText="Precio" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="descripcion" HeaderText="Categoría" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="dsConsulta" runat="server" 
                ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                SelectCommand="SELECT p.idProducto, p.nombre, p.precio, c.descripcion 
                               FROM productos p 
                               INNER JOIN categorias c ON p.idCategoria = c.idCategoria">
            </asp:SqlDataSource>

            <br />
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Inicio.aspx">Volver al Menú Principal</asp:HyperLink>
        </div>
    </form>
</body>
</html>