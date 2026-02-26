using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the session variable is null
            if (Session["UserUser"] == null)
            {
                // Redirect unauthorized users to login page
                Response.Redirect("login.aspx");
            }
            LoadFeaturedProperties();
        }
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // Capture user input
            string location = txtLocation.Text.Trim();
            string type = ddlType.SelectedValue;

            // Redirect to a Results page with QueryStrings
            // This allows the next page to fetch data based on these filters
            Response.Redirect($"Properties.aspx?loc={location}&type={type}");
        }
        private void LoadFeaturedProperties()
        {
            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // NEWID() picks random rows, TOP 8 limits the count
                string query = "SELECT TOP 8 * FROM [properties] ORDER BY NEWID()";
                SqlCommand cmd = new SqlCommand(query, con);

                try
                {
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    rptProperties.DataSource = dr;
                    rptProperties.DataBind();
                }
                catch (Exception ex)
                {
                    // Handle error
                }
            }
        }
    }
}