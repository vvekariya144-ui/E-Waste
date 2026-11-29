using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminCategoryRates : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("IconSvg");
            dt.Columns.Add("CategoryName");
            dt.Columns.Add("Subtext");
            dt.Columns.Add("UnitType");
            dt.Columns.Add("PayoutRate");
            dt.Columns.Add("RewardPoints");

            string laptopSvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='2' y='3' width='20' height='14' rx='2' ry='2'></rect><line x1='2' y1='20' x2='22' y2='20'></line></svg>";
            string mobileSvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='5' y='2' width='14' height='20' rx='2' ry='2'></rect><line x1='12' y1='18' x2='12.01' y2='18'></line></svg>";
            string printerSvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><polyline points='6 9 6 2 18 2 18 9'></polyline><path d='M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2'></path><rect x='6' y='14' width='12' height='8'></rect></svg>";
            string batterySvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='1' y='6' width='18' height='12' rx='2'></rect><line x1='23' y1='11' x2='23' y2='13'></line></svg>";
            string accessorySvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='2' y='4' width='20' height='8' rx='2'></rect><rect x='6' y='12' width='12' height='8' rx='2'></rect></svg>";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Categoryname, Rateperunit, Unittype, Description, Iconname FROM Categories WHERE Status = @Status ORDER BY Id", con);
                cmd.Parameters.AddWithValue("@Status", "Active");

                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string icon = dr["Iconname"] != DBNull.Value ? dr["Iconname"].ToString().ToLower() : "";
                    string svg = accessorySvg;
                    if (icon.Contains("laptop") || icon.Contains("computer")) svg = laptopSvg;
                    else if (icon.Contains("mobile") || icon.Contains("phone")) svg = mobileSvg;
                    else if (icon.Contains("printer")) svg = printerSvg;
                    else if (icon.Contains("battery")) svg = batterySvg;

                    string unitType = dr["Unittype"] != DBNull.Value ? dr["Unittype"].ToString() : "Per Piece";
                    string unitShort = unitType.ToLower().Contains("kg") ? "kg" : "piece";
                    decimal rate = Convert.ToDecimal(dr["Rateperunit"]);

                    dt.Rows.Add(
                        svg,
                        dr["Categoryname"].ToString(),
                        dr["Description"] != DBNull.Value ? dr["Description"].ToString() : "",
                        unitType,
                        "\u20B9 " + rate.ToString("N2") + " / " + unitShort,
                        "+25 PTS"
                    );
                }
                dr.Close();
            }

            gvCategories.DataSource = dt;
            gvCategories.DataBind();
        }
    }
}
