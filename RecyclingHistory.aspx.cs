using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class RecyclingHistory : Page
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
                LoadHistory();
            }
        }

        private void LoadHistory()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ItemName");
            dt.Columns.Add("ItemDesc");
            dt.Columns.Add("CompletedDate");
            dt.Columns.Add("PriceEarned");
            dt.Columns.Add("RewardPoints");

            int userId = Convert.ToInt32(Session["UserId"]);
            int totalPoints = 0;
            int totalItems = 0;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT p.Itemname, p.Itemdetails, p.Quantity, h.Completeddate, h.Priceearned, h.Rewardpoints
                                                  FROM RecyclingHistory h
                                                  INNER JOIN PickupRequests p ON h.Requestid = p.Id
                                                  WHERE h.Userid = @UserId
                                                  ORDER BY h.Id DESC", con);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string dateText = dr["Completeddate"] != DBNull.Value
                        ? Convert.ToDateTime(dr["Completeddate"]).ToString("dd MMM yyyy, hh:mm tt")
                        : "";
                    decimal earned = dr["Priceearned"] != DBNull.Value ? Convert.ToDecimal(dr["Priceearned"]) : 0;
                    int pts = dr["Rewardpoints"] != DBNull.Value ? Convert.ToInt32(dr["Rewardpoints"]) : 0;
                    int qty = dr["Quantity"] != DBNull.Value ? Convert.ToInt32(dr["Quantity"]) : 1;

                    totalPoints += pts;
                    totalItems += qty;

                    dt.Rows.Add(
                        dr["Itemname"].ToString(),
                        dr["Itemdetails"] != DBNull.Value ? dr["Itemdetails"].ToString() : "",
                        dateText,
                        "\u20B9 " + earned.ToString("N0"),
                        "+" + pts + " Points"
                    );
                }
                dr.Close();
            }

            lblTotalPoints.Text = totalPoints + " Points";
            lblTotalRecycled.Text = totalItems + " Items";

            gvHistory.DataSource = dt;
            gvHistory.DataBind();
        }
    }
}
