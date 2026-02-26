using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.seller
{
    public partial class updateProperty : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) Response.Redirect("../login.aspx");

            if (!IsPostBack)
            {
                // Get the ID from the URL
                if (Request.QueryString["id"] != null)
                {
                    LoadPropertyData(Request.QueryString["id"]);
                }
            }
        }

        private void LoadPropertyData(string id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM [properties] WHERE Id = @id AND seller_id = @sid";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@sid", Session["UserId"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtTitle.Text = dr["title"].ToString();
                    txtPrice.Text = dr["price"].ToString();
                    txtLocation.Text = dr["location"].ToString();
                    txtDesc.Text = dr["description"].ToString();

                    // New fields to fetch
                    ddlPropType.SelectedValue = dr["property_type"].ToString();
                    ddlType.SelectedValue = dr["type"].ToString();
                    txtBedrooms.Text = dr["bedrooms"].ToString();
                    txtArea.Text = dr["area"].ToString();

                    string[] images = dr["image"].ToString().Split('|');
                    imgCurrent.ImageUrl = "~/" + images[0];
                    ViewState["OldImages"] = dr["image"].ToString();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string propId = Request.QueryString["id"];
            string finalImagePath = ViewState["OldImages"].ToString();

            if (fuThumbnail.HasFile)
            {
                string fileName = DateTime.Now.Ticks.ToString() + "_" + fuThumbnail.FileName;
                fuThumbnail.SaveAs(Server.MapPath("~/images/") + fileName);

                string[] images = finalImagePath.Split('|');
                images[0] = "images/" + fileName;
                finalImagePath = string.Join("|", images);
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Added the 4 new columns to the UPDATE query
                string query = @"UPDATE [properties] SET 
                        title=@title, price=@price, location=@location, 
                        description=@desc, image=@img, 
                        property_type=@ptype, type=@type, bedrooms=@bed, area=@area 
                        WHERE Id=@id AND seller_id=@sid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@price", Convert.ToDecimal(txtPrice.Text));
                cmd.Parameters.AddWithValue("@location", txtLocation.Text.Trim());
                cmd.Parameters.AddWithValue("@desc", txtDesc.Text.Trim());
                cmd.Parameters.AddWithValue("@img", finalImagePath);

                // New Parameters
                cmd.Parameters.AddWithValue("@ptype", ddlPropType.SelectedValue);
                cmd.Parameters.AddWithValue("@type", ddlType.SelectedValue);
                cmd.Parameters.AddWithValue("@bed", txtBedrooms.Text.Trim());
                cmd.Parameters.AddWithValue("@area", Convert.ToDecimal(txtArea.Text));

                cmd.Parameters.AddWithValue("@id", propId);
                cmd.Parameters.AddWithValue("@sid", Session["UserId"]);

                con.Open();
                cmd.ExecuteNonQuery();
                Response.Redirect("sellerhome.aspx");
            }
        }
    }
}