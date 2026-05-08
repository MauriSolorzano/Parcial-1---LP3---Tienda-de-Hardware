<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Modificar.aspx.cs" Inherits="Parcial_LP3.Modificar" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="style.css" rel="stylesheet" type="text/css" />
    <title>Modificar Producto</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Modificar Producto de Hardware</h2>
            <hr />
            
            <p>Seleccione Producto: 
    <asp:DropDownList ID="ddlProductos" runat="server" DataSourceID="dsProductos" 
        DataTextField="nombre" DataValueField="idProducto" AutoPostBack="True" 
        OnSelectedIndexChanged="ddlProductos_SelectedIndexChanged"
        AppendDataBoundItems="true">
        
        <asp:ListItem Value="0">-- Seleccione un producto --</asp:ListItem>
        
    </asp:DropDownList>
</p>

            <p>Nombre: <asp:TextBox ID="txtNombre" runat="server"></asp:TextBox></p>
            <p>Precio: <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox></p>
            <p>Categoría: 
                <asp:DropDownList ID="ddlCategorias" runat="server" DataSourceID="dsCategorias" 
                    DataTextField="descripcion" DataValueField="idCategoria">
                </asp:DropDownList>
            </p>

            <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cambios" OnClick="btnGuardar_Click" />
            <br /><br />
            <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>

            <!-- DataSource -->
            <asp:SqlDataSource ID="dsProductos" runat="server" ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                SelectCommand="SELECT * FROM productos"></asp:SqlDataSource>
            
            <asp:SqlDataSource ID="dsCategorias" runat="server" ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                SelectCommand="SELECT * FROM categorias"></asp:SqlDataSource>

            <asp:SqlDataSource ID="dsModificar" runat="server" ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
    UpdateCommand="UPDATE productos SET nombre=@nombre, precio=@precio, idCategoria=@idCat WHERE idProducto=@id">
    <UpdateParameters>
        <asp:ControlParameter ControlID="txtNombre" Name="nombre" PropertyName="Text" Type="String" />
        
        <asp:ControlParameter ControlID="txtPrecio" Name="precio" PropertyName="Text" Type="Decimal" />
        
        <asp:ControlParameter ControlID="ddlCategorias" Name="idCat" PropertyName="SelectedValue" Type="Int32" />
        <asp:ControlParameter ControlID="ddlProductos" Name="id" PropertyName="SelectedValue" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>

            <hr />
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Inicio.aspx">Volver al Menú Principal</asp:HyperLink>
        </div>
    </form>
</body>
</html>