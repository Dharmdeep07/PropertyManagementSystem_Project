using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Properties : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string loc = Request.QueryString["loc"];
                string type = Request.QueryString["type"];

                if (!string.IsNullOrEmpty(loc) || !string.IsNullOrEmpty(type))
                {
                    SearchProperties(loc, type);
                }
                else
                {
                    LoadAllProperties();
                }
            }
        }

        private void SearchProperties(string loc, string type)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // First: Try exact match for both Location AND Type
                string query = "SELECT * FROM [properties] WHERE location LIKE @loc AND property_type = @type";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@loc", "%" + loc + "%");
                cmd.Parameters.AddWithValue("@type", type);

                con.Open();
                DataTable dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                if (dt.Rows.Count > 0)
                {
                    litTitle.Text = $"Results in <span>{loc}</span>";
                    rptProperties.DataSource = dt;
                }
                else
                {
                    // Fallback: If no match, show all other properties in that location
                    lblStatusMsg.Text = $"No {type}s available in {loc}. Check out other options in this area:";
                    litTitle.Text = "Suggested for You";

                    string fallbackQuery = "SELECT * FROM [properties] WHERE location LIKE @loc";
                    SqlCommand fCmd = new SqlCommand(fallbackQuery, con);
                    fCmd.Parameters.AddWithValue("@loc", "%" + loc + "%");

                    rptProperties.DataSource = fCmd.ExecuteReader();
                }
                rptProperties.DataBind();
            }
        }

        private void LoadAllProperties()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM [properties] ORDER BY created_at DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                rptProperties.DataSource = cmd.ExecuteReader();
                rptProperties.DataBind();
            }
        }
    }
}