using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.admin
{
    public partial class manageProperties : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security: Ensure only Admin is logged in
            if (Session["AdminUser"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["sid"] != null)
                {
                    string sid = Request.QueryString["sid"];
                    lblSellerId.Text = sid;
                    LoadProperties(sid);
                }
                else
                {
                    Response.Redirect("dashboard.aspx");
                }
            }
        }

        private void LoadProperties(string sid)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Fetch properties belonging specifically to the seller ID passed in URL
                string query = "SELECT * FROM [properties] WHERE seller_id = @sid ORDER BY created_at DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@sid", sid);

                con.Open();
                rptProperties.DataSource = cmd.ExecuteReader();
                rptProperties.DataBind();
            }
        }

        protected void btnDelete_Command(object sender, CommandEventArgs e)
        {
            int propId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Admin has power to delete any property regardless of seller session
                string query = "DELETE FROM [properties] WHERE Id = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", propId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            // Refresh the list for the current seller
            LoadProperties(Request.QueryString["sid"]);
        }
    }
}