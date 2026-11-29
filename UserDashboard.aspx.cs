using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class UserDashboard : Page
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
                LoadUserInfoAndStats();
                LoadRecentPickups();
            }
        }

        private void LoadUserInfoAndStats()
        {
            string fullName = Session["UserName"] != null ? Session["UserName"].ToString() : "User";
            lblUserName.Text = fullName;
            lblGreetingName.Text = fullName.Split(' ')[0];

            string[] parts = fullName.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2)
                lblAvatarInitials.Text = (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
            else if (parts.Length == 1)
                lblAvatarInitials.Text = parts[0][0].ToString().ToUpper();

            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand earnedCmd = new SqlCommand("SELECT ISNULL(SUM(Priceearned), 0) FROM RecyclingHistory WHERE Userid = @UserId", con);
                earnedCmd.Parameters.AddWithValue("@UserId", userId);
                decimal totalEarned = Convert.ToDecimal(earnedCmd.ExecuteScalar());
                lblTotalEarned.Text = "\u20B9 " + totalEarned.ToString("N0");

                SqlCommand pendingCmd = new SqlCommand("SELECT COUNT(*) FROM PickupRequests WHERE Userid = @UserId AND Status = @Status", con);
                pendingCmd.Parameters.AddWithValue("@UserId", userId);
                pendingCmd.Parameters.AddWithValue("@Status", "Pending");
                int pendingCount = Convert.ToInt32(pendingCmd.ExecuteScalar());
                lblPendingCount.Text = pendingCount.ToString();

                SqlCommand compCmd = new SqlCommand("SELECT COUNT(*) FROM PickupRequests WHERE Userid = @UserId AND Status = @Status", con);
                compCmd.Parameters.AddWithValue("@UserId", userId);
                compCmd.Parameters.AddWithValue("@Status", "Completed");
                int compCount = Convert.ToInt32(compCmd.ExecuteScalar());
                lblCompletedCount.Text = compCount.ToString();

                SqlCommand ptsCmd = new SqlCommand("SELECT ISNULL(SUM(Rewardpoints), 0) FROM RecyclingHistory WHERE Userid = @UserId", con);
                ptsCmd.Parameters.AddWithValue("@UserId", userId);
                int pts = Convert.ToInt32(ptsCmd.ExecuteScalar());
                lblRewardPoints.Text = pts + " PTS";
            }
        }

        private void LoadRecentPickups()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ItemName");
            dt.Columns.Add("ItemDesc");
            dt.Columns.Add("PickupDate");
            dt.Columns.Add("EstimatedPrice");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");

            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT TOP 10 Itemname, Itemdetails, Pickupdate, Pickuptimeslot, Estimatedprice, Status 
                                                  FROM PickupRequests WHERE Userid = @UserId ORDER BY Id DESC", con);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Pending";
                    string statusClass = "badge-pending";
                    if (status == "Accepted") statusClass = "badge-accepted";
                    else if (status == "Completed") statusClass = "badge-completed";

                    string dateText = "";
                    if (dr["Pickupdate"] != DBNull.Value)
                    {
                        dateText = Convert.ToDateTime(dr["Pickupdate"]).ToString("dd MMM yyyy");
                    }
                    if (dr["Pickuptimeslot"] != DBNull.Value && !string.IsNullOrEmpty(dr["Pickuptimeslot"].ToString()))
                    {
                        dateText += ", " + dr["Pickuptimeslot"].ToString();
                    }

                    decimal price = dr["Estimatedprice"] != DBNull.Value ? Convert.ToDecimal(dr["Estimatedprice"]) : 0;

                    dt.Rows.Add(
                        dr["Itemname"].ToString(),
                        dr["Itemdetails"] != DBNull.Value ? dr["Itemdetails"].ToString() : "",
                        dateText,
                        "\u20B9 " + price.ToString("N0"),
                        status,
                        statusClass
                    );
                }
                dr.Close();
            }

            gvRecentPickups.DataSource = dt;
            gvRecentPickups.DataBind();
        }
    }
}
