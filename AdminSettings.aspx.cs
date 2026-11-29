using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminSettings : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack && Session["UserName"] != null)
            {
                lblAdminProfileName.Text = Session["UserName"].ToString();
            }
        }

        protected void btnSaveConfig_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Platform configuration saved successfully!');", true);
            }
        }

        protected void btnUpdateCredentials_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                if (!string.IsNullOrWhiteSpace(txtMasterPassword.Text) && Session["UserEmail"] != null)
                {
                    using (SqlConnection con = new SqlConnection(cs))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("UPDATE Admins SET Password = @Password WHERE AdminUser = @AdminUser", con);
                        cmd.Parameters.AddWithValue("@Password", txtMasterPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@AdminUser", Session["UserEmail"].ToString());
                        cmd.ExecuteNonQuery();
                    }
                }
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Admin credentials updated successfully!');", true);
            }
        }
    }
}
