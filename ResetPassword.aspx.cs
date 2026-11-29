using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class ResetPassword : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSavePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                if (Session["ResetEmail"] != null)
                {
                    using (SqlConnection con = new SqlConnection(cs))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("UPDATE Users SET Password = @Password WHERE Email = @Email", con);
                        cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", Session["ResetEmail"].ToString());
                        cmd.ExecuteNonQuery();
                    }
                    Session.Remove("ResetEmail");
                }
                Response.Redirect("Login.aspx");
            }
        }
    }
}
