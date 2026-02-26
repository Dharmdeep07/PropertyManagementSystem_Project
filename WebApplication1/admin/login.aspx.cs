using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.admin
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Querying the Admin table as per your schema
                string query = "SELECT * FROM [Admin] WHERE adminname=@user AND password=@pass";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@user", txtAdminName.Text.Trim());
                cmd.Parameters.AddWithValue("@pass", txtPassword.Text.Trim());
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    Session["AdminUser"] = dr["adminname"].ToString();
                    Response.Redirect("dashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid Admin Credentials.";
                }
            }
        }
    }
}