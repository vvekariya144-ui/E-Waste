using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminAddRecycler : Page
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

        protected void btnSaveRecycler_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO RecyclerPartners (Companyname, Contactperson, Email, Phone, Operatingzone, Totalpickupscompleted, Status, Joineddate) VALUES (@Companyname, @Contactperson, @Email, @Phone, @Operatingzone, 0, @Status, GETDATE())", con);
                    cmd.Parameters.AddWithValue("@Companyname", txtAgencyName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Contactperson", txtLicenseNo.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtContactEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", "");
                    cmd.Parameters.AddWithValue("@Operatingzone", ddlCoverageZone.SelectedValue);
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("AdminRecyclerPartners.aspx");
            }
        }
    }
}
