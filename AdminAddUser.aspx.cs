using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminAddUser : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        protected void btnSubmitUser_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtAddEmail.Text.Trim();
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con);
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    if (Convert.ToInt32(checkCmd.ExecuteScalar()) > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('A user with this email already exists!');", true);
                        return;
                    }

                   SqlCommand cmd = new SqlCommand("INSERT INTO Users (Fullname, Email, Phonenumber, Gender, Address, State, City, Pincode, Password, Role, Status, Joineddate) VALUES (@Fullname, @Email, @Phone, @Gender, @Address, @State, @City, @Pincode, @Password, @Role, @Status, GETDATE())", con);
                    cmd.Parameters.AddWithValue("@Fullname", txtAddName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Phone", txtAddPhone.Text.Trim());
                     cmd.Parameters.AddWithValue("@Gender", rblAddGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@Address", txtAddAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", ddlAddState.SelectedValue);
                    cmd.Parameters.AddWithValue("@City", ddlAddCity.SelectedValue);
                    cmd.Parameters.AddWithValue("@Pincode", txtAddPincode.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtAddPassword.Text.Trim());
                    cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                    cmd.Parameters.AddWithValue("@Status", "Active");
                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("AdminManageUsers.aspx");
            }
        }
    }
}
