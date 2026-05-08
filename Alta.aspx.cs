using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Parcial_LP3
{
    public partial class Alta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // No es necesario cargar el DDL manualmente, lo hace el SqlDataSource
        }

        protected void btnConfirmar_Click(object sender, EventArgs e)
        {
            try
            {
                // Llama al comando de inserción del SqlDataSource
                dsProductos.Insert();
                
                lblMensaje.Text = "Producto cargado correctamente";
                lblMensaje.ForeColor = System.Drawing.Color.Green;

                // Limpiar campos para una nueva carga
                txtNombre.Text = "";
                txtPrecio.Text = "";
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al guardar: " + ex.Message;
                lblMensaje.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}