using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        // Replace with your actual connection string from Web.config
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                try
                {
                    // Updated Query to check for the specific role selected by the user
                    string query = "SELECT Id,username, role FROM [User] WHERE username = @user AND password = @pass AND role = @role";
                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@user", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@pass", txtPassword.Text.Trim());
                    cmd.Parameters.AddWithValue("@role", rblLoginRole.SelectedValue); // Get value from RadioButtonList

                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // Set Sessions
                        Session["UserId"] = dr["Id"].ToString();
                        Session["UserUser"] = dr["username"].ToString();
                        Session["UserRole"] = dr["role"].ToString();

                        // Check role and redirect to specific homepages
                        string role = dr["role"].ToString().ToLower();

                        if (role == "seller")
                        {
                            Response.Redirect("seller/sellerhome.aspx");
                        }
                        else
                        {
                            // Default for buyers
                            Response.Redirect("home.aspx");
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Invalid credentials or account type.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error: " + ex.Message;
                }
            }
        }
    }
}



