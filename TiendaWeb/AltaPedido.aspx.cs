using System;
using System.Configuration;
using System.Data.SqlClient;

namespace TiendaWeb
{
    public partial class AltaPedido : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // solo la primera vez que carga la página
            {
                CargarProductos();
            }
        }

        private void CargarProductos()
        {
            string conexion = ConfigurationManager.ConnectionStrings["TiendaConnectionString2"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "SELECT IdProducto, Nombre FROM Productos";
                SqlCommand cmd = new SqlCommand(query, conn);

                try
                {
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    ddlProducto.DataSource = dr;
                    ddlProducto.DataTextField = "Nombre";   // lo que ve el usuario
                    ddlProducto.DataValueField = "IdProducto"; // lo que se guarda
                    ddlProducto.DataBind();
                }
                catch (Exception ex)
                {
                    lblMensaje.Text = "Error al cargar productos: " + ex.Message;
                    lblMensaje.CssClass = "text-danger";
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            string conexion = ConfigurationManager.ConnectionStrings["TiendaConnectionString2"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "INSERT INTO Pedidos (NombreCliente, Direccion, IdProducto, Cantidad) " +
                               "VALUES (@NombreCliente, @Direccion, @IdProducto, @Cantidad)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@NombreCliente", txtNombre.Text);
                cmd.Parameters.AddWithValue("@Direccion", txtDireccion.Text);
                cmd.Parameters.AddWithValue("@IdProducto", ddlProducto.SelectedValue);
                cmd.Parameters.AddWithValue("@Cantidad", txtCantidad.Text);

                try
                {
                    conn.Open();
                    int filas = cmd.ExecuteNonQuery();

                    if (filas > 0)
                    {
                        lblMensaje.Text = "✅ Pedido registrado correctamente.";
                        lblMensaje.CssClass = "text-success fw-bold";

                        // limpiar campos
                        txtNombre.Text = "";
                        txtDireccion.Text = "";
                        txtCantidad.Text = "";
                        ddlProducto.SelectedIndex = 0;
                    }
                    else
                    {
                        lblMensaje.Text = "⚠️ No se pudo registrar el pedido.";
                        lblMensaje.CssClass = "text-danger fw-bold";
                    }
                }
                catch (Exception ex)
                {
                    lblMensaje.Text = "Error: " + ex.Message;
                    lblMensaje.CssClass = "text-danger fw-bold";
                }
            }
        }
    }
}
