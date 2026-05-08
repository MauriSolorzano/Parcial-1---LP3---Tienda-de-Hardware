using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Parcial_LP3
{
    public partial class Modificar : System.Web.UI.Page
    {
        protected void ddlProductos_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Si seleccionó el placeholder, limpiamos todo y salimos
            if (ddlProductos.SelectedValue == "0")
            {
                txtNombre.Text = "";
                txtPrecio.Text = "";
                lblMensaje.Text = "";
                ViewState["nombreOriginal"] = null;
                return;
            }

            DataView dv = (DataView)dsProductos.Select(DataSourceSelectArguments.Empty);
            dv.RowFilter = "idProducto = " + ddlProductos.SelectedValue;

            if (dv.Count > 0)
            {
                txtNombre.Text = dv[0]["nombre"].ToString();
                txtPrecio.Text = dv[0]["precio"].ToString();
                ddlCategorias.SelectedValue = dv[0]["idCategoria"].ToString();

                // Guardamos valores para la validación de cambios exigida
                ViewState["nombreOriginal"] = txtNombre.Text;
                ViewState["precioOriginal"] = txtPrecio.Text;
                ViewState["catOriginal"] = ddlCategorias.SelectedValue;
                lblMensaje.Text = ""; // Limpiar mensajes previos
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            // 1. Verificamos que el ViewState no sea nulo (esto evita el error que tuviste)
            if (ViewState["nombreOriginal"] == null)
            {
                lblMensaje.Text = "Por favor, seleccione un producto primero.";
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // 2. VALIDACIÓN: ¿Hubo cambios?
            bool huboCambios = txtNombre.Text != ViewState["nombreOriginal"].ToString() ||
                               txtPrecio.Text != ViewState["precioOriginal"].ToString() ||
                               ddlCategorias.SelectedValue != ViewState["catOriginal"].ToString();

            if (!huboCambios)
            {
                lblMensaje.Text = "Debe modificar al menos un campo antes de guardar."; 
        lblMensaje.ForeColor = System.Drawing.Color.Orange;
                return;
            }

            try
            {
                dsModificar.Update();
        lblMensaje.Text = "Producto actualizado correctamente.";
                lblMensaje.ForeColor = System.Drawing.Color.Green;

                // Actualizamos el ViewState con los nuevos valores por si quiere seguir editando
                ViewState["nombreOriginal"] = txtNombre.Text;
                ViewState["precioOriginal"] = txtPrecio.Text;
                ViewState["catOriginal"] = ddlCategorias.SelectedValue;

                ddlProductos.DataBind();
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error: " + ex.Message;
            }
        }
    }
}