<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Baja.aspx.cs" Inherits="Parcial_LP3.Baja" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="style.css" rel="stylesheet" type="text/css" />
    <title>Baja de Producto</title>
    <script type="text/javascript">
        function confirmarBaja() {
            return confirm("Esta seguro de que desea eliminar este producto?");
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Eliminar Producto de Hardware</h2>
            <hr />
            
            <p> Seleccione el producto a eliminar: <br />
                <asp:DropDownList ID="ddlProductos" runat="server" DataSourceID="dsProductos" 
                    DataTextField="nombre" DataValueField="idProducto">
                </asp:DropDownList>
            </p>

            <!-- El OnClientClick dispara el mensaje de confirmación en JavaScript antes de ir al servidor -->
            <asp:Button ID="btnEliminar" runat="server" Text="Eliminar Producto" 
                OnClientClick="return confirmarBaja();" OnClick="btnEliminar_Click" />
            
            <br /><br />
            <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>

            <!-- Origen de datos para llenar el combo -->
            <asp:SqlDataSource ID="dsProductos" runat="server" 
                ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                SelectCommand="SELECT idProducto, nombre FROM productos">
            </asp:SqlDataSource>

            <!-- Origen de datos para la eliminación -->
            <asp:SqlDataSource ID="dsEliminar" runat="server" 
                ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                DeleteCommand="DELETE FROM productos WHERE idProducto = @idProducto">
                <DeleteParameters>
                    <asp:ControlParameter ControlID="ddlProductos" Name="idProducto" PropertyName="SelectedValue" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <hr />
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Inicio.aspx">Volver al Menú Principal</asp:HyperLink>
        </div>
    </form>
</body>
</html>