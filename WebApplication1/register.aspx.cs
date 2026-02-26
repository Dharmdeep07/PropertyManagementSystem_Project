using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                try
                {
                    // Connected Architecture: INSERT Command
                    // We only insert columns we need; 'Id' is auto-increment, 'created_at' is getdate()
                    string query = "INSERT INTO [User] (username, email, password, role) VALUES (@uname, @email, @pass, @role)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@uname", txtRegUser.Text.Trim());
                    cmd.Parameters.AddWithValue("@email", txtRegEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@pass", txtRegPass.Text.Trim()); // Note: Use hashing in real production
                    cmd.Parameters.AddWithValue("@role", rblRole.SelectedValue);

                    con.Open();
                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        // Success - Redirect to login with a success flag
                        Response.Write("<script>alert('Account created successfully!'); window.location='login.aspx';</script>");
                    }
                }
                catch (Exception ex)
                {
                    lblRegMsg.Text = "Registration failed: " + ex.Message;
                    lblRegMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}