using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class Login : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session.Clear();
                if (Request.QueryString["registered"] == "1")
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Registration successful! Please login with your email and password.";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text.Trim();

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    // Check Admin table first
                    SqlCommand adminCmd = new SqlCommand("SELECT Id, AdminUser FROM Admins WHERE AdminUser = @AdminUser AND Password = @Password", con);
                    adminCmd.Parameters.AddWithValue("@AdminUser", email);
                    adminCmd.Parameters.AddWithValue("@Password", password);

                    SqlDataReader adminDr = adminCmd.ExecuteReader();
                    if (adminDr.Read())
                    {
                        Session["AdminId"] = adminDr["Id"].ToString();
                        Session["UserRole"] = "Admin";
                        Session["UserName"] = adminDr["AdminUser"].ToString();
                        Session["UserEmail"] = adminDr["AdminUser"].ToString();
                        adminDr.Close();
                        Response.Redirect("AdminDashboard.aspx");
                        return;
                    }
                    adminDr.Close();

                    // Check Users table
                    SqlCommand userCmd = new SqlCommand("SELECT Id, Fullname, Email, Role, Status FROM Users WHERE Email = @Email AND Password = @Password", con);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    userCmd.Parameters.AddWithValue("@Password", password);

                    SqlDataReader userDr = userCmd.ExecuteReader();
                    if (userDr.Read())
                    {
                        string status = userDr["Status"].ToString();
                        if (status.Equals("Suspended", StringComparison.OrdinalIgnoreCase))
                        {
                            userDr.Close();
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            lblMessage.Text = "Your account is suspended. Please contact administrator.";
                            lblMessage.Visible = true;
                            return;
                        }

                        string role = userDr["Role"].ToString();
                        Session["UserId"] = userDr["Id"].ToString();
                        Session["UserName"] = userDr["Fullname"].ToString();
                        Session["UserEmail"] = userDr["Email"].ToString();
                        Session["UserRole"] = role;
                        userDr.Close();

                        if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                        {
                            Response.Redirect("AdminDashboard.aspx");
                        }
                        else
                        {
                            Response.Redirect("UserDashboard.aspx");
                        }
                        return;
                    }
                    userDr.Close();
                }

                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid email or password. Please register first if you don't have an account.";
                lblMessage.Visible = true;
            }
        }

        protected void btnOpenForgotModal_Click(object sender, EventArgs e)
        {
            pnlForgotModal.Visible = true;
            pnlStep1_SendOtp.Visible = true;
            pnlStep2_VerifyOtp.Visible = false;
            pnlStep3_ResetPassword.Visible = false;
            pnlStep4_Success.Visible = false;
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlForgotModal.Visible = false;
        }

        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtForgotEmail.Text.Trim();
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con);
                    cmd.Parameters.AddWithValue("@Email", email);
                    int count = Convert.ToInt32(cmd.ExecuteScalar());

                    if (count == 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email not found in our records. Please register first.');", true);
                        return;
                    }
                }

                Session["ResetEmail"] = email;
                Session["ResetOTP"] = "123456";
                lblSentEmail.Text = email;
                pnlStep1_SendOtp.Visible = false;
                pnlStep2_VerifyOtp.Visible = true;
                ClientScript.RegisterStartupScript(this.GetType(), "otpAlert", "alert('OTP sent to your email! (Use OTP: 123456)');", true);
            }
        }

        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string enteredOtp = txtModalOtp1.Text.Trim() + txtModalOtp2.Text.Trim() +
                                    txtModalOtp3.Text.Trim() + txtModalOtp4.Text.Trim() +
                                    txtModalOtp5.Text.Trim() + txtModalOtp6.Text.Trim();

                string expectedOtp = Session["ResetOTP"] != null ? Session["ResetOTP"].ToString() : "123456";

                if (enteredOtp == expectedOtp)
                {
                    pnlStep2_VerifyOtp.Visible = false;
                    pnlStep3_ResetPassword.Visible = true;
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "otpErr", "alert('Invalid OTP! Please enter 123456.');", true);
                }
            }
        }

        protected void btnSavePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && Session["ResetEmail"] != null)
            {
                string email = Session["ResetEmail"].ToString();
                string newPass = txtNewPass.Text.Trim();

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE Users SET Password = @Password WHERE Email = @Email", con);
                    cmd.Parameters.AddWithValue("@Password", newPass);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.ExecuteNonQuery();
                }

                Session.Remove("ResetOTP");
                Session.Remove("ResetEmail");
                pnlStep3_ResetPassword.Visible = false;
                pnlStep4_Success.Visible = true;
            }
        }
    }
}
