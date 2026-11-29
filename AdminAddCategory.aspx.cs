using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminAddCategory : Page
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

        protected void btnSaveCat_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                decimal rate = 0;
                decimal.TryParse(txtBaseRate.Text.Trim(), out rate);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO Categories (Categoryname, Rateperunit, Unittype, Description, Iconname, Status) VALUES (@Categoryname, @Rateperunit, @Unittype, @Description, @Iconname, @Status)", con);
                    cmd.Parameters.AddWithValue("@Categoryname", txtCatName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Rateperunit", rate);
                    cmd.Parameters.AddWithValue("@Unittype", ddlUnitType.SelectedValue);
                    cmd.Parameters.AddWithValue("@Description", txtCatIcon.Text.Trim());
                    cmd.Parameters.AddWithValue("@Iconname", txtCatIcon.Text.Trim());
                    cmd.Parameters.AddWithValue("@Status", "Active");
                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("AdminCategoryRates.aspx");
            }
        }
    }
}
