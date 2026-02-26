using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.seller
{
    public partial class addProperty : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\final-project\WebApplication1\WebApplication1\App_Data\Database1.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security: Ensure only sellers access this
            if (Session["UserId"] == null || Session["UserRole"].ToString().ToLower() != "seller")
            {
                Response.Redirect("../login.aspx");
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                try
                {
                    List<string> savedPaths = new List<string>();
                    string physicalFolder = Server.MapPath("~/images/");

                    // 1. Handle Thumbnail (Always first)
                    if (fuThumbnail.HasFile)
                    {
                        string thumbName = DateTime.Now.Ticks.ToString() + "_thumb_" + fuThumbnail.FileName;
                        fuThumbnail.SaveAs(physicalFolder + thumbName);
                        savedPaths.Add("images/" + thumbName);
                    }
                    else
                    {
                        lblMsg.Text = "Please upload a thumbnail image.";
                        return;
                    }

                    // 2. Handle Gallery (Up to 4 more)
                    if (fuGallery.HasFiles)
                    {
                        int galleryLimit = Math.Min(fuGallery.PostedFiles.Count, 4);
                        for (int i = 0; i < galleryLimit; i++)
                        {
                            HttpPostedFile file = fuGallery.PostedFiles[i];
                            string fileName = DateTime.Now.Ticks.ToString() + "_gallery_" + file.FileName;
                            file.SaveAs(physicalFolder + fileName);
                            savedPaths.Add("images/" + fileName);
                        }
                    }

                    // Join all into the format: thumb|gal1|gal2...
                    string pipeSeparatedPaths = string.Join("|", savedPaths);

                    string query = @"INSERT INTO [properties] 
                (title, description, price, type, property_type, bedrooms, area, location, image, status, seller_id) 
                VALUES (@title, @desc, @price, @type, @ptype, @bed, @area, @loc, @img, @status, @sid)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@desc", txtDesc.Text.Trim());
                    cmd.Parameters.AddWithValue("@price", Convert.ToDecimal(txtPrice.Text));
                    cmd.Parameters.AddWithValue("@type", ddlType.SelectedValue);
                    cmd.Parameters.AddWithValue("@ptype", ddlPropType.SelectedValue);
                    cmd.Parameters.AddWithValue("@bed", txtBedrooms.Text.Trim());
                    cmd.Parameters.AddWithValue("@area", Convert.ToDecimal(txtArea.Text));
                    cmd.Parameters.AddWithValue("@loc", txtLocation.Text.Trim());
                    cmd.Parameters.AddWithValue("@img", pipeSeparatedPaths);
                    cmd.Parameters.AddWithValue("@status", "available"); // Fixed scalar variable error
                    cmd.Parameters.AddWithValue("@sid", Session["UserId"]);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    Response.Write("<script>alert('Property Listed Successfully!'); window.location='sellerhome.aspx';</script>");
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                }
            }
        }
    }
}