using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class ContactUs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserUser"] == null)
            {
                // Redirect unauthorized users to login page
                Response.Redirect("login.aspx");
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["PropertyDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO ContactUs (FullName, Email, Phone, Subject, Message, Rating) " +
                               "VALUES (@FullName,@Email,@Phone,@Subject,@Message,@Rating)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Subject", txtSubject.Text);
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text);
                cmd.Parameters.AddWithValue("@Rating", ddlRating.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();

                lblMsg.Text = "Thank you! Your feedback has been submitted successfully.";

                txtName.Text = txtEmail.Text = txtPhone.Text = txtSubject.Text = txtMessage.Text = "";
                ddlRating.SelectedIndex = 0;
            }
        }
    }
}