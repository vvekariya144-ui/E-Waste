using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminRecyclerPartners : Page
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
                LoadRecyclers();
            }
        }

        private void LoadRecyclers()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("IconSvg");
            dt.Columns.Add("AgencyName");
            dt.Columns.Add("License");
            dt.Columns.Add("Zone");
            dt.Columns.Add("Region");
            dt.Columns.Add("TotalProcessed");
            dt.Columns.Add("ActiveAssignments");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");
            dt.Columns.Add("ActionText");

            string buildingSvg = "<svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='#1b6938' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='4' y='2' width='16' height='20' rx='2' ry='2'></rect><line x1='9' y1='6' x2='9.01' y2='6'></line><line x1='15' y1='6' x2='15.01' y2='6'></line><line x1='9' y1='10' x2='9.01' y2='10'></line><line x1='15' y1='10' x2='15.01' y2='14'></line><line x1='9' y1='14' x2='9.01' y2='14'></line><line x1='15' y1='14' x2='15.01' y2='14'></line></svg>";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT r.Companyname, r.Email, r.Operatingzone, r.Totalpickupscompleted, r.Status,
                                                         (SELECT COUNT(*) FROM PickupRequests p WHERE p.Recyclerid = r.Id AND p.Status = 'Accepted') AS ActiveCount
                                                  FROM RecyclerPartners r ORDER BY r.Id DESC", con);
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Verified";
                    string statusClass = status == "Verified" ? "badge-verified" : "badge-review";
                    string actionText = status == "Verified" ? "Assign Jobs" : "Approve >";
                    int total = dr["Totalpickupscompleted"] != DBNull.Value ? Convert.ToInt32(dr["Totalpickupscompleted"]) : 0;
                    int active = dr["ActiveCount"] != DBNull.Value ? Convert.ToInt32(dr["ActiveCount"]) : 0;

                    dt.Rows.Add(
                        buildingSvg,
                        dr["Companyname"].ToString(),
                        "Email: " + (dr["Email"] != DBNull.Value ? dr["Email"].ToString() : "N/A"),
                        dr["Operatingzone"] != DBNull.Value ? dr["Operatingzone"].ToString() : "Gujarat Zone",
                        "Gujarat Region",
                        total + " Pickups",
                        active + " Active",
                        status,
                        statusClass,
                        actionText
                    );
                }
                dr.Close();
            }

            gvRecyclers.DataSource = dt;
            gvRecyclers.DataBind();
        }
    }
}
