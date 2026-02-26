using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.seller
{
    public partial class sellerhome : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check
            if (Session["UserId"] == null || Session["UserRole"].ToString().ToLower() != "seller")
            {
                Response.Redirect("../login.aspx");
            }

            if (!IsPostBack)
            {
                LoadMyProperties();
            }
        }

        private void LoadMyProperties()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Fetch properties for the logged-in seller
                string query = "SELECT * FROM [properties] WHERE seller_id = @sid ORDER BY created_at DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@sid", Session["UserId"]);

                con.Open();
                rptMyProperties.DataSource = cmd.ExecuteReader();
                rptMyProperties.DataBind();
            }
        }

        protected void btnDelete_Command(object sender, CommandEventArgs e)
        {
            int propId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM [properties] WHERE Id = @id AND seller_id = @sid";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", propId);
                cmd.Parameters.AddWithValue("@sid", Session["UserId"]);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            LoadMyProperties(); // Refresh the list
        }
    }
}