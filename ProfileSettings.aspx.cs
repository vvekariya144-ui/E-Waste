using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class ProfileSettings : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Fullname, Email, Phonenumber, Address, State, City, Pincode FROM Users WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", userId);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string city = dr["City"] != DBNull.Value ? dr["City"].ToString() : "";
                    string state = dr["State"] != DBNull.Value && !string.IsNullOrEmpty(dr["State"].ToString()) ? dr["State"].ToString() : "Gujarat";

                    lblProfileHeaderName.Text = dr["Fullname"].ToString();
                    lblProfileHeaderSub.Text = dr["Email"].ToString() + (string.IsNullOrEmpty(city) ? "" : " • " + city + ", " + state);
                    txtProfileName.Text = dr["Fullname"].ToString();
                    txtProfileEmail.Text = dr["Email"].ToString();
                    txtProfilePhone.Text = dr["Phonenumber"] != DBNull.Value ? dr["Phonenumber"].ToString() : "";
                    txtProfileAddress.Text = dr["Address"] != DBNull.Value ? dr["Address"].ToString() : "";

                    if (ddlProfileState.Items.FindByValue(state) != null)
                        ddlProfileState.SelectedValue = state;

                    if (ddlProfileCity.Items.FindByValue(city) != null)
                        ddlProfileCity.SelectedValue = city;

                    txtProfilePincode.Text = dr["Pincode"] != DBNull.Value ? dr["Pincode"].ToString() : "";
                }
                dr.Close();
            }
        }

        protected void btnSavePersonal_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE Users SET Fullname = @Fullname, Email = @Email, Phonenumber = @Phone, Address = @Address, State = @State, City = @City, Pincode = @Pincode WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Fullname", txtProfileName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtProfileEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtProfilePhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtProfileAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", ddlProfileState.SelectedValue);
                    cmd.Parameters.AddWithValue("@City", ddlProfileCity.SelectedValue);
                    cmd.Parameters.AddWithValue("@Pincode", txtProfilePincode.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }

                Session["UserName"] = txtProfileName.Text.Trim();
                Session["UserEmail"] = txtProfileEmail.Text.Trim();
                lblProfileHeaderName.Text = txtProfileName.Text.Trim();
                lblProfileHeaderSub.Text = txtProfileEmail.Text.Trim() + " • " + ddlProfileCity.SelectedValue + ", " + ddlProfileState.SelectedValue;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Profile updated successfully!');", true);
            }
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Id = @Id AND Password = @Password", con);
                    checkCmd.Parameters.AddWithValue("@Id", userId);
                    checkCmd.Parameters.AddWithValue("@Password", txtCurrPwd.Text.Trim());
                    int match = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (match == 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Current password is incorrect!');", true);
                        return;
                    }

                    SqlCommand cmd = new SqlCommand("UPDATE Users SET Password = @NewPassword WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@NewPassword", txtNewPwd.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Password updated successfully!');", true);
            }
        }
    }
}
