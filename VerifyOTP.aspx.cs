using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class VerifyOTP : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtEmail.Text.Trim();
                string enteredOtp = txtOtp1.Text.Trim() + txtOtp2.Text.Trim() +
                                    txtOtp3.Text.Trim() + txtOtp4.Text.Trim() +
                                    txtOtp5.Text.Trim() + txtOtp6.Text.Trim();

                if (enteredOtp != "123456")
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Invalid OTP! Please enter static OTP 123456.');", true);
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con);
                    cmd.Parameters.AddWithValue("@Email", email);
                    int exists = Convert.ToInt32(cmd.ExecuteScalar());

                    if (exists == 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email not found! Please register first.');", true);
                        return;
                    }
                }

                Session["ResetEmail"] = email;
                Response.Redirect("ResetPassword.aspx");
            }
        }
    }
}
