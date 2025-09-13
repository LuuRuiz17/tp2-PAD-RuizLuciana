using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace TiendaWeb
{
    public partial class ListadoProductos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Cargar productos inicialmente
                CargarProductos();
            }
        }

        private void CargarProductos(string filtro = "")
        {
            string conexion = ConfigurationManager.ConnectionStrings["TiendaConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "SELECT IdProducto, Nombre, Precio, Stock FROM Productos";

                if (!string.IsNullOrEmpty(filtro))
                {
                    query += " WHERE Nombre LIKE @filtro";
                }

                SqlCommand cmd = new SqlCommand(query, conn);

                if (!string.IsNullOrEmpty(filtro))
                {
                    cmd.Parameters.AddWithValue("@filtro", "%" + filtro + "%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    da.Fill(dt);
                    GridViewProductos.DataSource = dt;
                    GridViewProductos.DataBind();
                }
                catch (Exception ex)
                {
                    // Mostrar error en lblMensaje o consola según prefieras
                    Response.Write("<script>alert('Error al cargar productos: " + ex.Message + "');</script>");
                }
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            CargarProductos(filtro);
        }
    }
}
