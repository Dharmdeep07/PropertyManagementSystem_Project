using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class PropertyDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserUser"] == null)
            {
                // Redirect unauthorized users to login page
                Response.Redirect("login.aspx");
            }
            if (Request.QueryString["id"] != null)
            {
                string propId = Request.QueryString["id"];
                LoadDetails(propId);
            }
        }

        private void LoadDetails(string id)
        {
            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM [properties] WHERE Id = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblTitle.Text = dr["title"].ToString();
                    lblPrice.Text = string.Format("{0:N0}", dr["price"]);
                    lblLocation.Text = dr["location"].ToString();
                    lblType.Text = dr["property_type"].ToString();
                    lblArea.Text = dr["area"].ToString();
                    lblBHK.Text = dr["bedrooms"].ToString();
                    lblDesc.Text = dr["description"].ToString();

                    // Split the image column by '|' and bind to slider
                    string imagesRaw = dr["image"].ToString();
                    string[] imageList = imagesRaw.Split('|');
                    rptSlider.DataSource = imageList;
                    rptSlider.DataBind();
                }
            }
        }
    }
}