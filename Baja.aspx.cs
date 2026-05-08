using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Parcial_LP3
{
    public partial class Baja : System.Web.UI.Page
    {
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            try
            {
                // Ejecuta el DeleteCommand del SqlDataSource
                dsEliminar.Delete(); 
                
                lblMensaje.Text = "Producto eliminado correctamente.";
                lblMensaje.ForeColor = System.Drawing.Color.Blue;

                // Refrescar el DropDownList para que desaparezca el producto borrado
                ddlProductos.DataBind();
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al eliminar: " + ex.Message;
                lblMensaje.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}