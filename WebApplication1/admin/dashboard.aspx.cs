using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.admin
{
    public partial class dashboard : System.Web.UI.Page
    {
        // Connection string as defined in your project
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Security Check: Only allow logged-in Admins
            if (Session["AdminUser"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        // 2. Fetch all users from the database
        private void LoadUsers()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                try
                {
                    con.Open();

                    // 1. Fetch Stats
                    string countUsers = "SELECT COUNT(*) FROM [User]";
                    string countSellers = "SELECT COUNT(*) FROM [User] WHERE role = 'seller'";
                    string countProps = "SELECT COUNT(*) FROM [properties]";

                    SqlCommand cmd1 = new SqlCommand(countUsers, con);
                    litTotalUsers.Text = cmd1.ExecuteScalar().ToString();

                    SqlCommand cmd2 = new SqlCommand(countSellers, con);
                    litTotalSellers.Text = cmd2.ExecuteScalar().ToString();

                    SqlCommand cmd3 = new SqlCommand(countProps, con);
                    litTotalProperties.Text = cmd3.ExecuteScalar().ToString();

                    // 2. Fetch User Table Data
                    string query = "SELECT Id, username, email, role FROM [User] ORDER BY role DESC";
                    SqlCommand cmdData = new SqlCommand(query, con);
                    SqlDataReader dr = cmdData.ExecuteReader();

                    gvUsers.DataSource = dr;
                    gvUsers.DataBind();
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }
        }

        // 3. Handle Row Editing (The event causing your current error)
        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            // Sets the row to "Edit Mode"
            gvUsers.EditIndex = e.NewEditIndex;
            LoadUsers();
        }

        // 4. Handle Row Deleting (The event causing your current error)
        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // Access the Primary Key (Id) defined in DataKeyNames
            string userId = gvUsers.DataKeys[e.RowIndex].Value.ToString();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM [User] WHERE Id = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", userId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Refresh the list after deletion
            LoadUsers();
        }

        // 5. Cancel Edit Mode
        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            LoadUsers();
        }
    }
}