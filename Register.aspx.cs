using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class Register : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string fullName = txtFullName.Text.Trim();
                string email = txtRegEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string gender = rblGender.SelectedValue;
                string address = txtAddress.Text.Trim();
                string state = ddlState.SelectedValue;
                string city = ddlCity.SelectedValue;
                string pincode = txtPincode.Text.Trim();
                string password = txtRegPassword.Text.Trim();

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con);
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (exists > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('This email is already registered. Please login.');", true);
                        return;
                    }

                    SqlCommand cmd = new SqlCommand("INSERT INTO Users (Fullname, Email, Phonenumber, Gender, Address, State, City, Pincode, Password, Role, Status, Joineddate) VALUES (@Fullname, @Email, @Phonenumber, @Gender, @Address, @State, @City, @Pincode, @Password, @Role, @Status, GETDATE())", con);
                    cmd.Parameters.AddWithValue("@Fullname", fullName);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Phonenumber", phone);
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@State", state);
                    cmd.Parameters.AddWithValue("@City", city);
                    cmd.Parameters.AddWithValue("@Pincode", pincode);
                    cmd.Parameters.AddWithValue("@Password", password);
                    cmd.Parameters.AddWithValue("@Role", "User");
                    cmd.Parameters.AddWithValue("@Status", "Active");

                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("Login.aspx?registered=1");
            }
        }
    }
}
