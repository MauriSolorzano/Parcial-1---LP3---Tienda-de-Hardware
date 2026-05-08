<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Alta.aspx.cs" Inherits="Parcial_LP3.Alta" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="style.css" rel="stylesheet" type="text/css" />
    <title>Alta de Producto - Tienda Hardware</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Cargar Nuevo Producto de Hardware</h2>
            <hr />
            
            <p>
                Nombre del Producto: <br />
                <asp:TextBox ID="txtNombre" runat="server"></asp:TextBox>
            </p>
            <p>
                Precio: <br />
                <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox>
            </p>
            <p>
                Categoria: <br />
                <asp:DropDownList ID="ddlCategorias" runat="server" DataSourceID="dsCategorias" 
                    DataTextField="descripcion" DataValueField="idCategoria">
                </asp:DropDownList>
            </p>

            <asp:Button ID="btnConfirmar" runat="server" Text="Confirmar" OnClick="btnConfirmar_Click" />
            <br /><br />
            <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>

            <!-- Origen de datos para el DropDownList -->
            <asp:SqlDataSource ID="dsCategorias" runat="server" 
                ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                SelectCommand="SELECT idCategoria, descripcion FROM categorias">
            </asp:SqlDataSource>

            <!-- Origen de datos para la Inserción -->
            <asp:SqlDataSource ID="dsProductos" runat="server" 
                ConnectionString="<%$ ConnectionStrings:MiConexion %>" 
                InsertCommand="INSERT INTO productos (nombre, precio, idCategoria) VALUES (@nombre, @precio, @idCategoria)">
                <InsertParameters>
                    <asp:ControlParameter ControlID="txtNombre" Name="nombre" PropertyName="Text" />
                    <asp:ControlParameter ControlID="txtPrecio" Name="precio" PropertyName="Text" />
                    <asp:ControlParameter ControlID="ddlCategorias" Name="idCategoria" PropertyName="SelectedValue" />
                </InsertParameters>
            </asp:SqlDataSource>

            <hr />
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Inicio.aspx">Volver al Menú Principal</asp:HyperLink>
        </div>
    </form>
</body>
</html>